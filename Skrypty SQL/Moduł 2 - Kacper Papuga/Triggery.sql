-- Jedno konto główne dla pracownika (Indeks filtrowany)
CREATE UNIQUE INDEX UX_KontoBankowe_JednoGlowne
ON KontoBankowe (pr_id_pracownik)
WHERE kb_czy_glowne = 1;
GO

-- Zmiana konta na główne przy dodawaniu/aktualizacji (INSTEAD OF UPDATE)
CREATE TRIGGER TR_Konto_SingleGlowne
ON KontoBankowe
INSTEAD OF UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    -- Jeśli w aktualizacji ustawiamy konto jako główne, wyłączamy 'główność' u innych kont tego pracownika
    IF EXISTS (SELECT 1 FROM inserted WHERE kb_czy_glowne = 1)
    BEGIN
        UPDATE kb
        SET kb_czy_glowne = 0
        FROM KontoBankowe kb
        INNER JOIN inserted i ON kb.pr_id_pracownik = i.pr_id_pracownik
        WHERE i.kb_czy_glowne = 1;
    END

    UPDATE kb
    SET 
        kb.kb_numer_konta = i.kb_numer_konta,
        kb.kb_nazwa_banku = i.kb_nazwa_banku,
        kb.kb_waluta = i.kb_waluta,
        kb.kb_czy_glowne = i.kb_czy_glowne,
        kb.kb_czy_aktywne = i.kb_czy_aktywne
    FROM KontoBankowe kb
    INNER JOIN inserted i ON kb.kb_id = i.kb_id;
END;
GO

-- Niedopuszczenie nakładających się dat w HistoriaStanowisk
CREATE TRIGGER TR_Historia_BrakNakladania
ON HistoriaStanowisk
AFTER INSERT, UPDATE
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM HistoriaStanowisk h1
        JOIN HistoriaStanowisk h2
          ON h1.pr_id_pracownik = h2.pr_id_pracownik
         AND h1.hs_id <> h2.hs_id
         AND h1.hs_data_od < ISNULL(h2.hs_data_do, '9999-12-31')
         AND ISNULL(h1.hs_data_do, '9999-12-31') > h2.hs_data_od
    )
    BEGIN
        RAISERROR('Nakładające się okresy stanowisk', 16, 1)
        ROLLBACK
    END
END;
GO

-- Wykluczenie nakładania się okresów nieobecności
CREATE TRIGGER TR_Nieobecnosc_BrakNakladania
ON Nieobecnosc
AFTER INSERT, UPDATE
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM Nieobecnosc n1
        JOIN Nieobecnosc n2
          ON n1.pr_id_pracownik = n2.pr_id_pracownik
         AND n1.nb_id <> n2.nb_id
         AND n1.nb_data_od < n2.nb_data_do
         AND n1.nb_data_do > n2.nb_data_od
    )
    BEGIN
        RAISERROR('Nakładające się nieobecności', 16, 1)
        ROLLBACK
    END
END;
GO

-- Pracownik nie może mieć umów tego samego typu, których okresy trwania się nakładają
CREATE TRIGGER TR_Umowa_BrakNakladania_Typ
ON Umowa
AFTER INSERT, UPDATE
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN Umowa u
          ON u.pr_id_pracownik = i.pr_id_pracownik
         AND u.um_id <> i.um_id
         AND u.um_typ_umowy = i.um_typ_umowy
         AND i.um_data_od < ISNULL(u.um_data_do, '9999-12-31')
         AND ISNULL(i.um_data_do, '9999-12-31') > u.um_data_od
    )
    BEGIN
        RAISERROR('Nakładające się umowy tego samego typu', 16, 1)
        ROLLBACK
    END
END;
GO

-- Tylko jeden adres danego typu dla użytkownika (ustawianie poprzednich jako nieaktualne)
CREATE TRIGGER TR_Adres_Aktualny
ON Adres
AFTER INSERT, UPDATE
AS
BEGIN
    UPDATE A
    SET ad_czy_aktualny = 0
    FROM Adres A
    JOIN inserted i ON A.pr_id_pracownik = i.pr_id_pracownik
    WHERE A.ad_id <> i.ad_id
      AND A.ad_typ_adresu = i.ad_typ_adresu
END;
GO

-- Automatyczne zarządzanie historią stanowisk przy zmianach w tabeli Pracownik
CREATE TRIGGER TR_Historia_Pracownik_Update
ON Pracownik
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- 1. Obsługa INSERT (nowy pracownik)
    INSERT INTO HistoriaStanowisk (
        hs_id, hs_data_od, hs_data_do, hs_wynagrodzenie_podstawowe,
        hs_powod_zmiany, hs_data_utworzenia, st_id_stanowisko,
        dz_id_dzial, pr_id_pracownik
    )
    SELECT 
        -- Uwaga: Zakładam, że masz mechanizm generowania ID (np. IDENTITY), 
        -- jeśli hs_id nie jest autoincrement, należy tu dodać logikę generowania klucza.
        (SELECT ISNULL(MAX(hs_id), 0) FROM HistoriaStanowisk) + ROW_NUMBER() OVER (ORDER BY i.pr_id),
        i.pr_data_zatrudnienia, NULL, 0.00,
        'Nowy pracownik', GETDATE(), i.st_id_stanowisko,
        i.dz_id_dzial, i.pr_id
    FROM inserted i
    LEFT JOIN deleted d ON i.pr_id = d.pr_id
    WHERE d.pr_id IS NULL;

    -- 2. Obsługa UPDATE (zmiana stanowiska lub działu)
    DECLARE @Zmiany TABLE (
        PR_Id INT,
        ST_Id INT,
        DZ_Id INT
    );

    INSERT INTO @Zmiany
    SELECT i.pr_id, i.st_id_stanowisko, i.dz_id_dzial
    FROM inserted i
    INNER JOIN deleted d ON i.pr_id = d.pr_id
    WHERE ISNULL(i.st_id_stanowisko, -1) <> ISNULL(d.st_id_stanowisko, -1)
       OR ISNULL(i.dz_id_dzial, -1) <> ISNULL(d.dz_id_dzial, -1);

    IF EXISTS (SELECT 1 FROM @Zmiany)
    BEGIN
        -- Zamknięcie poprzedniego rekordu
        UPDATE h
        SET hs_data_do = CAST(GETDATE() AS DATE)
        FROM HistoriaStanowisk h
        INNER JOIN @Zmiany z ON h.pr_id_pracownik = z.PR_Id
        WHERE h.hs_data_do IS NULL;

        -- Dodanie nowego rekordu
        INSERT INTO HistoriaStanowisk (
            hs_id, hs_data_od, hs_data_do, hs_wynagrodzenie_podstawowe,
            hs_powod_zmiany, hs_data_utworzenia, st_id_stanowisko,
            dz_id_dzial, pr_id_pracownik
        )
        SELECT 
            (SELECT ISNULL(MAX(hs_id), 0) FROM HistoriaStanowisk) + ROW_NUMBER() OVER (ORDER BY z.PR_Id),
            CAST(GETDATE() AS DATE), NULL, 0.00,
            'Zmiana stanowiska/działu', GETDATE(), z.ST_Id,
            z.DZ_Id, z.PR_Id
        FROM @Zmiany z;
    END
END;
GO

-- Walidacja limitów urlopu
CREATE TRIGGER TR_Nieobecnosc_WalidacjaLimitow_Final
ON Nieobecnosc
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1 
        FROM inserted i
        INNER JOIN LimitUrlopu lu ON i.pr_id_pracownik = lu.pr_id_pracownik 
                                 AND i.tn_id_typ_nieobecnosci = lu.tn_id_typ_nieobecnosci
                                 AND YEAR(i.nb_data_od) = lu.lu_rok
    )
    BEGIN
        DECLARE @PracownikId INT, @Rok INT, @TypId INT;
        DECLARE @DniWnioskowane INT, @LimitCalkowity INT, @SumaWykorzystana INT;

        SELECT 
            @PracownikId = i.pr_id_pracownik,
            @TypId = i.tn_id_typ_nieobecnosci,
            @Rok = YEAR(i.nb_data_od),
            @DniWnioskowane = DATEDIFF(day, i.nb_data_od, i.nb_data_do) + 1
        FROM inserted i;

        SELECT @LimitCalkowity = (lu_limit_bazowy + ISNULL(lu_dni_przeniesione, 0))
        FROM LimitUrlopu
        WHERE pr_id_pracownik = @PracownikId 
          AND tn_id_typ_nieobecnosci = @TypId 
          AND lu_rok = @Rok;

        SELECT @SumaWykorzystana = ISNULL(SUM(DATEDIFF(day, nb_data_od, nb_data_do) + 1), 0)
        FROM Nieobecnosc
        WHERE pr_id_pracownik = @PracownikId 
          AND tn_id_typ_nieobecnosci = @TypId 
          AND YEAR(nb_data_od) = @Rok
          AND nb_status IN ('Zatwierdzony', 'Oczekujący')
          AND nb_id NOT IN (SELECT nb_id FROM inserted);

        IF (@SumaWykorzystana + @DniWnioskowane) > @LimitCalkowity
        BEGIN
            DECLARE @Dostepne INT = @LimitCalkowity - @SumaWykorzystana;
            DECLARE @Msg NVARCHAR(255) = N'Błąd walidacji limitu! Typ nieobecności jest limitowany. ' + 
                                         N'Pozostało: ' + CAST(@Dostepne AS NVARCHAR(10)) + 
                                         N' dni. Wnioskowano o: ' + CAST(@DniWnioskowane AS NVARCHAR(10)) + N'.';
            
            RAISERROR(@Msg, 16, 1);
            ROLLBACK TRANSACTION;
        END
    END
END;
GO