CREATE TABLE Status_zasobow (
    sz_id_status INT IDENTITY(1,1) PRIMARY KEY,
    sz_nazwa_statusu NVARCHAR(30) NOT NULL
);

CREATE TABLE Typ_Naczepy (
    tn_id_typ_naczepy INT IDENTITY(1,1) PRIMARY KEY,
    tn_nazwa_typu NVARCHAR(50) NOT NULL,
    tn_ladownosc_ton DECIMAL(5,2) NOT NULL
);

CREATE TABLE Firmy_Ubezpieczeniowe (
    fu_id_firma INT IDENTITY(1,1) PRIMARY KEY,
    fu_nazwa_firmy NVARCHAR(100) NOT NULL,
    fu_nip CHAR(10) NOT NULL,
    fu_nr_telefonu NVARCHAR(20)
);

CREATE TABLE Czesci_Eksploatacyjne (
    ce_id_czesc INT IDENTITY(1,1) PRIMARY KEY,
    ce_nazwa_czesci NVARCHAR(100) NOT NULL,
    ce_nr_katalogowy NVARCHAR(50) NOT NULL,
    ce_producent_czesci NVARCHAR(50)
);

CREATE TABLE Magazyn_Czesci_Wlasny (
    mcw_id_magazyn INT IDENTITY(1,1) PRIMARY KEY,
    mcw_nazwa_magazynu NVARCHAR(50) NOT NULL,
    mcw_adres_magazynu NVARCHAR(100) NOT NULL,
    mcw_pojemnosc_magazynu INT
);

CREATE TABLE Marki_Pojazdów (
    ma_id_marka INT IDENTITY(1,1) PRIMARY KEY,
    ma_nazwa_marki NVARCHAR(50) NOT NULL
);

CREATE TABLE Modele_Pojazdow (
    mo_id_model INT IDENTITY(1,1) PRIMARY KEY,
    mo_fk_id_marka INT NOT NULL,
    mo_nazwa_modelu NVARCHAR(50) NOT NULL,
    CONSTRAINT fk_model_marka FOREIGN KEY (mo_fk_id_marka) REFERENCES Marki_Pojazdów(ma_id_marka)
);

CREATE TABLE Pojazd (
    po_id_pojazd INT IDENTITY(1,1) PRIMARY KEY,
    po_fk_id_model INT NOT NULL,
    po_fk_id_typ_naczepy INT,
    po_fk_id_status INT NOT NULL,
    po_nr_rejestracyjny NVARCHAR(15) NOT NULL UNIQUE,
    po_nr_vin NVARCHAR(17) NOT NULL UNIQUE,
    po_rok_produkcji INT NOT NULL,
    po_aktualny_przebieg INT NOT NULL,
    CONSTRAINT fk_pojazd_model FOREIGN KEY (po_fk_id_model) REFERENCES Modele_Pojazdow(mo_id_model),
    CONSTRAINT fk_pojazd_naczepa FOREIGN KEY (po_fk_id_typ_naczepy) REFERENCES Typ_Naczepy(tn_id_typ_naczepy),
    CONSTRAINT fk_pojazd_status FOREIGN KEY (po_fk_id_status) REFERENCES Status_zasobow(sz_id_status)
);

CREATE TABLE Ubezpieczenia_Polisy (
    up_id_polisa INT IDENTITY(1,1) PRIMARY KEY,
    up_fk_id_pojazd INT NOT NULL,
    up_fk_id_firma INT NOT NULL,
    up_nr_polisy NVARCHAR(50) NOT NULL,
    up_data_od DATE NOT NULL,
    up_data_do DATE NOT NULL,
    up_koszt_polisy DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_polisa_pojazd FOREIGN KEY (up_fk_id_pojazd) REFERENCES Pojazd(po_id_pojazd),
    CONSTRAINT fk_polisa_firma FOREIGN KEY (up_fk_id_firma) REFERENCES Firmy_Ubezpieczeniowe(fu_id_firma)
);

CREATE TABLE Historia_Serwisowa (
    hs_id_serwis INT IDENTITY(1,1) PRIMARY KEY,
    hs_fk_id_pojazd INT NOT NULL,
    hs_fk_id_czesc INT,
    hs_fk_id_magazyn INT,
    hs_data_serwisu DATE NOT NULL,
    hs_opis_naprawy NVARCHAR(MAX) NOT NULL,
    hs_koszt_serwisu DECIMAL(10,2),
    CONSTRAINT fk_serwis_pojazd FOREIGN KEY (hs_fk_id_pojazd) REFERENCES Pojazd(po_id_pojazd),
    CONSTRAINT fk_serwis_czesc FOREIGN KEY (hs_fk_id_czesc) REFERENCES Czesci_Eksploatacyjne(ce_id_czesc),
    CONSTRAINT fk_serwis_magazyn FOREIGN KEY (hs_fk_id_magazyn) REFERENCES Magazyn_Czesci_Wlasny(mcw_id_magazyn)
);

CREATE TABLE Dokumenty_Pojazdu (
    dp_id_dokument INT IDENTITY(1,1) PRIMARY KEY,
    dp_fk_id_pojazd INT NOT NULL,
    dp_typ_dokumentu NVARCHAR(50) NOT NULL,
    dp_nr_dokumentu NVARCHAR(50) NOT NULL,
    dp_data_waznosci DATE NOT NULL,
    CONSTRAINT fk_dokument_pojazd FOREIGN KEY (dp_fk_id_pojazd) REFERENCES Pojazd(po_id_pojazd)
);

CREATE TABLE Karty_paliwowe (
    kp_id_karta INT IDENTITY(1,1) PRIMARY KEY,
    kp_fk_id_pojazd INT NOT NULL,
    kp_nr_karty NVARCHAR(30) NOT NULL,
    kp_operator NVARCHAR(50) NOT NULL,
    kp_data_waznosci DATE NOT NULL,
    CONSTRAINT fk_karta_pojazd FOREIGN KEY (kp_fk_id_pojazd) REFERENCES Pojazd(po_id_pojazd)
);

CREATE TABLE Wyposazenie_Pojazdow (
    wp_id_wyposazenie INT IDENTITY(1,1) PRIMARY KEY,
    wp_fk_id_pojazd INT NOT NULL,
    wp_nazwa_sprzetu NVARCHAR(100) NOT NULL,
    wp_nr_seryjny_sprzetu NVARCHAR(50),
    CONSTRAINT fk_wyposazenie_pojazd FOREIGN KEY (wp_fk_id_pojazd) REFERENCES Pojazd(po_id_pojazd)
);

CREATE TABLE Rejestr_Wypożyczeń_Sprzętu (
    rws_id_wypozyczenie INT IDENTITY(1,1) PRIMARY KEY,
    rws_fk_id_wyposazenie INT NOT NULL,
    rws_data_wypozyczenia DATETIME NOT NULL DEFAULT GETDATE(),
    rws_data_zwrotu DATETIME,
    rws_osoba_odpowiedzialna NVARCHAR(100) NOT NULL,
    CONSTRAINT fk_rejestr_wyposazenie FOREIGN KEY (rws_fk_id_wyposazenie) REFERENCES Wyposazenie_Pojazdow(wp_id_wyposazenie)
);

CREATE TABLE Przeglądy_Pojazdów (
    pp_id_przeglad INT IDENTITY(1,1) PRIMARY KEY,
    pp_fk_id_pojazd INT NOT NULL,
    pp_data_przegladu DATE NOT NULL,
    pp_termin_nastepnego DATE NOT NULL,
    pp_wynik_przegladu NVARCHAR(20) NOT NULL,
    CONSTRAINT fk_przeglad_pojazd FOREIGN KEY (pp_fk_id_pojazd) REFERENCES Pojazd(po_id_pojazd)
);