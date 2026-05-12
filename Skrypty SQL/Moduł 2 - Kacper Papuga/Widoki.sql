-----------------------
CREATE VIEW VW_AktywniPracownicy AS
SELECT *
FROM Pracownik
WHERE pr_czy_aktywny = 1;
GO

-----------------------
CREATE VIEW VW_AktywniKierowcy AS
SELECT 
    p.pr_id,
    p.pr_imie,
    p.pr_nazwisko,
    p.pr_pesel,
    s.st_nazwa AS NazwaStanowiska,
    d.dz_nazwa AS NazwaDzialu,
    p.pr_email,
    p.pr_nr_telefon AS pr_telefon,
    p.pr_data_zatrudnienia
FROM Pracownik p
JOIN Stanowisko s ON p.st_id_stanowisko = s.st_id
JOIN Dzial d ON p.dz_id_dzial = d.dz_id
WHERE s.st_czy_kierowca = 1 
  AND p.pr_czy_aktywny = 1;
GO

-----------------------
CREATE VIEW VW_WynagrodzeniePelne AS
SELECT 
    w.wn_id,
    w.pr_id_pracownik,
    w.wn_rok,
    w.wn_mieisac AS wn_miesiac, -- uwzględniono literówkę z CREATE TABLE
    w.wn_kwota_brutto
    + ISNULL(SUM(p.pm_kwota),0)
    - ISNULL(SUM(k.kr_kwota),0) AS KwotaFinalna
FROM Wynagrodzenie w
LEFT JOIN Premia p ON p.wn_id_wynagrodzenia = w.wn_id
LEFT JOIN Kara k ON k.wn_id_wynagrodzenia = w.wn_id
GROUP BY w.wn_id, w.pr_id_pracownik, w.wn_rok, w.wn_mieisac, w.wn_kwota_brutto;
GO

-----------------------
CREATE VIEW VW_WygasajaceUprawnienia AS
SELECT u.*
FROM UprawnieniePracownika u
JOIN RodzajUprawnien r ON r.ru_id = u.ru_id_rodzaj_uprawnienia
WHERE u.up_data_waznosci <= DATEADD(DAY, r.ru_alert_dni_przed, GETDATE());
GO

-----------------------
CREATE VIEW VW_SredniCzasPracyMiesieczny AS
SELECT 
    p.pr_id,
    p.pr_imie,
    p.pr_nazwisko,
    s.st_nazwa AS Stanowisko,
    YEAR(ec.ec_data) AS Rok,
    MONTH(ec.ec_data) AS Miesiac,
    CAST(AVG(ec.ec_godziny_pracy) AS DECIMAL(10,2)) AS SredniCzasPracyGodziny,
    CAST(SUM(ec.ec_godziny_pracy) AS DECIMAL(10,2)) AS SumaGodzinWMiesiacu,
    COUNT(ec.ec_id) AS LiczbaDniPracy
FROM Pracownik p
JOIN EwidencjaCzasuPracy ec ON p.pr_id = ec.pr_id_pracownik
JOIN Stanowisko s ON p.st_id_stanowisko = s.st_id
WHERE p.pr_czy_aktywny = 1
GROUP BY 
    p.pr_id, 
    p.pr_imie, 
    p.pr_nazwisko, 
    s.st_nazwa, 
    YEAR(ec.ec_data), 
    MONTH(ec.ec_data);
GO

-----------------------
CREATE VIEW VW_PozostalyUrlopWypoczynkowy AS
WITH SumaWykorzystana AS (
    SELECT 
        n.pr_id_pracownik,
        n.tn_id_typ_nieobecnosci,
        SUM(DATEDIFF(DAY, n.nb_data_od, n.nb_data_do) + 1) AS DniWykorzystane
    FROM Nieobecnosc n
    INNER JOIN TypNieobecnosci tn ON n.tn_id_typ_nieobecnosci = tn.tn_id
    WHERE tn.tn_nazwa LIKE '%Wypoczynkowy%'
      AND YEAR(n.nb_data_od) = YEAR(GETDATE())
      AND n.nb_status IN ('Zatwierdzony', 'Oczekujący')
    GROUP BY n.pr_id_pracownik, n.tn_id_typ_nieobecnosci
)
SELECT 
    p.pr_id,
    p.pr_imie,
    p.pr_nazwisko,
    lu.lu_rok AS Rok,
    lu.lu_limit_bazowy,
    ISNULL(lu.lu_dni_przeniesione, 0) AS DniPrzeniesione,
    (lu.lu_limit_bazowy + ISNULL(lu.lu_dni_przeniesione, 0)) AS LimitLaczny,
    ISNULL(sw.DniWykorzystane, 0) AS Wykorzystano,
    (lu.lu_limit_bazowy + ISNULL(lu.lu_dni_przeniesione, 0) - ISNULL(sw.DniWykorzystane, 0)) AS PozostaloDni
FROM Pracownik p
INNER JOIN LimitUrlopu lu ON p.pr_id = lu.pr_id_pracownik
INNER JOIN TypNieobecnosci tn ON lu.tn_id_typ_nieobecnosci = tn.tn_id
LEFT JOIN SumaWykorzystana sw ON p.pr_id = sw.pr_id_pracownik 
                             AND lu.tn_id_typ_nieobecnosci = sw.tn_id_typ_nieobecnosci
WHERE tn.tn_nazwa LIKE '%Wypoczynkowy%'
  AND lu.lu_rok = YEAR(GETDATE())
  AND p.pr_czy_aktywny = 1;
GO

-----------------------
CREATE VIEW View_ByliPracownicy AS
SELECT 
    p.pr_id,
    p.pr_imie + ' ' + p.pr_nazwisko AS Pracownik,
    p.pr_pesel,
    p.pr_data_zatrudnienia,
    p.pr_data_zwolnienia,
    DATEDIFF(MONTH, p.pr_data_zatrudnienia, p.pr_data_zwolnienia) AS StazWMiesiacach,
    s.st_nazwa AS OstatnieStanowisko,
    d.dz_nazwa AS OstatniDzial,
    (SELECT TOP 1 hs_powod_zmiany 
     FROM HistoriaStanowisk 
     WHERE pr_id_pracownik = p.pr_id 
     ORDER BY hs_data_od DESC) AS PowodOdejscia,
    u.um_wynagrodzenie_brutto AS OstatnieWynagrodzenie,
    u.um_typ_umowy AS TypOstatniejUmowy
FROM Pracownik p
LEFT JOIN Stanowisko s ON p.st_id_stanowisko = s.st_id
LEFT JOIN Dzial d ON p.dz_id_dzial = d.dz_id
LEFT JOIN Umowa u ON p.pr_id = u.pr_id_pracownik
WHERE p.pr_czy_aktywny = 0;
GO