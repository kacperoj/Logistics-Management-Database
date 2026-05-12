

CREATE TABLE kontrahenci (
    ko_id INT IDENTITY(1,1) PRIMARY KEY,
    ko_nazwa NVARCHAR(255) NOT NULL,
    ko_nip CHAR(10) UNIQUE,
    ko_adres_siedziby NVARCHAR(255)
);

CREATE TABLE status_zlecenia (
    sz_id INT IDENTITY(1,1) PRIMARY KEY,
    sz_nazwa_statusu NVARCHAR(50) NOT NULL
);

CREATE TABLE jednostki_logistyczne (
    jl_id INT IDENTITY(1,1) PRIMARY KEY,
    jl_kod_jednostki NVARCHAR(50) NOT NULL,
    jl_nazwa NVARCHAR(100) NOT NULL,
    jl_waga_maksymalna_kg DECIMAL(10,2) CHECK (jl_waga_maksymalna_kg > 0)
);

CREATE TABLE lokalizacja_transportowa (
    lt_id INT IDENTITY(1,1) PRIMARY KEY,
    lt_nazwa_lokalizacji NVARCHAR(255) NOT NULL,
    lt_adres NVARCHAR(255),
    lt_kod_pocztowy NVARCHAR(20),
    lt_miejscowosc NVARCHAR(100),
    lt_kraj NVARCHAR(50)
);

CREATE TABLE sklad_sprzetu (
    ss_id INT IDENTITY(1,1) PRIMARY KEY,
    ss_nazwa_skladu NVARCHAR(100) NOT NULL,
    ss_opis NVARCHAR(255)
);

CREATE TABLE typ_operacji (
    to_id INT IDENTITY(1,1) PRIMARY KEY,
    to_nazwa_operacji NVARCHAR(100) NOT NULL
);

CREATE TABLE osoby_kontraktowe (
    ok_id INT IDENTITY(1,1) PRIMARY KEY,
    ok_id_kontrahenta INT NOT NULL,
    ok_imie NVARCHAR(50) NOT NULL,
    ok_nazwisko NVARCHAR(50) NOT NULL,
    ok_telefon NVARCHAR(9) NOT NULL,
    ok_email NVARCHAR(100) NOT NULL,
    CONSTRAINT FK_osoby_kontraktowe_kontrahenci FOREIGN KEY (ok_id_kontrahenta) REFERENCES kontrahenci(ko_id)
);

CREATE TABLE pojazdy_skladu (
    ps_id INT IDENTITY(1,1) PRIMARY KEY,
    ps_id_skladu_sprzetu INT NOT NULL,
    ps_id_pojazdu INT NOT NULL,
    CONSTRAINT FK_pojazdy_skladu_sklad_sprzetu FOREIGN KEY (ps_id_skladu_sprzetu) REFERENCES sklad_sprzetu(ss_id)
);

CREATE TABLE zlecenie_spedycyjne (
    zs_id INT IDENTITY(1,1) PRIMARY KEY,
    zs_id_kontrahenta INT NOT NULL,
    zs_id_pracownika INT NOT NULL,
    zs_id_statusu INT NOT NULL,
    zs_numer_zlecenia NVARCHAR(50) NOT NULL UNIQUE,
    zs_data_utworzenia DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_zlecenie_spedycyjne_kontrahenci FOREIGN KEY (zs_id_kontrahenta) REFERENCES kontrahenci(ko_id),
    CONSTRAINT FK_zlecenie_spedycyjne_status_zlecenia FOREIGN KEY (zs_id_statusu) REFERENCES status_zlecenia(sz_id)
);

CREATE TABLE wymagania_specjalne (
    ws_id INT IDENTITY(1,1) PRIMARY KEY,
    ws_id_zlecenia INT NOT NULL,
    ws_opis_wymagania NVARCHAR(200) NOT NULL,
    CONSTRAINT FK_wymagania_specjalne_zlecenie_spedycyjne FOREIGN KEY (ws_id_zlecenia) REFERENCES zlecenie_spedycyjne(zs_id)
);

CREATE TABLE reklamacje_kontraktowe (
    rk_id INT IDENTITY(1,1) PRIMARY KEY,
    rk_id_zlecenie_spedycyjne INT NOT NULL ,
    rk_data_zgloszenia DATETIME DEFAULT GETDATE(),
    rk_opis_reklamacji NVARCHAR(MAX) NOT NULL,
    rk_status_reklamacji NVARCHAR(50),
    CONSTRAINT FK_reklamacje_kontraktowe_zlecenie_spedycyjne FOREIGN KEY (rk_id_zlecenie_spedycyjne) REFERENCES zlecenie_spedycyjne(zs_id)
);

CREATE TABLE szczegoly_spedycyjne (
    ssp_id INT IDENTITY(1,1) PRIMARY KEY,
    ssp_id_zlecenia INT NOT NULL,
    ssp_id_start_lokalizacja INT NOT NULL,
    ssp_id_koniec_lokalizacja INT NOT NULL,
    ssp_planowana_data_startu DATETIME NOT NULL,
    ssp_planowana_data_konca DATETIME NOT NULL,
    ssp_rzeczywista_data_startu DATETIME NULL,
    ssp_rzeczywista_data_konca DATETIME NULL,
    CONSTRAINT FK_szczegoly_spedycyjne_zlecenie_spedycyjne FOREIGN KEY (ssp_id_zlecenia) REFERENCES zlecenie_spedycyjne(zs_id),
    CONSTRAINT FK_szczegoly_spedycyjne_start_lokalizacja FOREIGN KEY (ssp_id_start_lokalizacja) REFERENCES lokalizacja_transportowa(lt_id),
    CONSTRAINT FK_szczegoly_spedycyjne_koniec_lokalizacja FOREIGN KEY (ssp_id_koniec_lokalizacja) REFERENCES lokalizacja_transportowa(lt_id)
);

CREATE TABLE ladunki (
    la_id INT IDENTITY(1,1) PRIMARY KEY,
    la_id_szczegolow_spedycyjnych INT NOT NULL,
    la_id_jednostki_logistycznej INT NOT NULL,
    la_opis_towaru NVARCHAR(255) NOT NULL,
    la_ilosc INT NOT NULL CHECK (la_ilosc > 0),
    la_waga_calkowita_kg DECIMAL(10,2) CHECK (la_waga_calkowita_kg > 0),
    CONSTRAINT FK_ladunki_szczegoly_spedycyjne FOREIGN KEY (la_id_szczegolow_spedycyjnych) REFERENCES szczegoly_spedycyjne(ssp_id),
    CONSTRAINT FK_ladunki_jednostki_logistyczne FOREIGN KEY (la_id_jednostki_logistycznej) REFERENCES jednostki_logistyczne(jl_id)
);

CREATE TABLE etapy_trasy (
    et_id INT IDENTITY(1,1) PRIMARY KEY,
    et_id_szczegolow_spedycyjnych INT NOT NULL,
    et_id_start_lokalizacja INT NOT NULL,
    et_id_koniec_lokalizacja INT NOT NULL,
    et_id_skladu_sprzetu INT NOT NULL,
    et_id_typu_operacji INT NOT NULL,
    et_czas_rozpoczecia DATETIME,
    et_czas_zakonczenia DATETIME,
    CONSTRAINT FK_etapy_trasy_szczegoly_spedycyjne FOREIGN KEY (et_id_szczegolow_spedycyjnych) REFERENCES szczegoly_spedycyjne(ssp_id),
    CONSTRAINT FK_etapy_trasy_start_lokalizacja FOREIGN KEY (et_id_start_lokalizacja) REFERENCES lokalizacja_transportowa(lt_id),
    CONSTRAINT FK_etapy_trasy_koniec_lokalizacja FOREIGN KEY (et_id_koniec_lokalizacja) REFERENCES lokalizacja_transportowa(lt_id),
    CONSTRAINT FK_etapy_trasy_sklad_sprzetu FOREIGN KEY (et_id_skladu_sprzetu) REFERENCES sklad_sprzetu(ss_id),
    CONSTRAINT FK_etapy_trasy_typ_operacji FOREIGN KEY (et_id_typu_operacji) REFERENCES typ_operacji(to_id)
);

CREATE TABLE sklad_ludzki (
    sl_id INT IDENTITY(1,1) PRIMARY KEY,
    sl_id_pracownika INT NOT NULL,
    sl_id_etapu_trasy INT NOT NULL,
    sl_rola_w_skladzie NVARCHAR(50),
    CONSTRAINT FK_sklad_ludzki_etapy_trasy FOREIGN KEY (sl_id_etapu_trasy) REFERENCES etapy_trasy(et_id)
);

CREATE TABLE zdjecie_zaladunku (
    zz_id INT IDENTITY(1,1) PRIMARY KEY,
    zz_id_ladunku INT NOT NULL,
    zz_url_pliku NVARCHAR(500) NOT NULL,
    zz_data_wykonania DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_zdjecie_zaladunku_ladunki FOREIGN KEY (zz_id_ladunku) REFERENCES ladunki(la_id)
);

CREATE TABLE zdarzenia_drogowe (
    zd_id INT IDENTITY(1,1) PRIMARY KEY,
    zd_id_etapu_trasy INT NOT NULL,
    zd_opis_zdarzenia NVARCHAR(500) NOT NULL,
    zd_data_zdarzenia DATETIME DEFAULT GETDATE(),
    zd_wplyw_na_czas_minuty INT CHECK (zd_wplyw_na_czas_minuty >= 0),
    CONSTRAINT FK_zdarzenia_drogowe_etapy_trasy FOREIGN KEY (zd_id_etapu_trasy) REFERENCES etapy_trasy(et_id)
);

CREATE TABLE dokumenty_cmr (
    dc_id INT IDENTITY(1,1) PRIMARY KEY,
    dc_id_zlecenia INT NOT NULL,
    dc_numer_serii_cmr NVARCHAR(50) NOT NULL UNIQUE,
    
    -- Dane formalne (Art. 6 Konwencji)
    dc_miejsce_wystawienia NVARCHAR(100),
    dc_data_wystawienia DATETIME DEFAULT GETDATE(),
    
    dc_dokumenty_zalaczone NVARCHAR(500), 
    dc_instrukcje_nadawcy NVARCHAR(MAX),  
    dc_instrukcje_przewoznika NVARCHAR(MAX), 
    
    dc_czy_adr BIT DEFAULT 0,            
    dc_numer_un NVARCHAR(10),            
    dc_kod_klasyfikacyjny NVARCHAR(10),    
    
    dc_koszty_nadawca DECIMAL(10,2) CHECK (dc_koszty_nadawca >= 0),      
    dc_koszty_odbiorca DECIMAL(10,2) CHECK (dc_koszty_odbiorca >= 0),    
    dc_waluta CHAR(3) DEFAULT 'EUR',
    
    dc_hash_dokumentu VARBINARY(64),       
    dc_status_podpisu_cyfrowego BIT DEFAULT 0,
    
    dc_klauzula_konwencji NVARCHAR(255) DEFAULT 'Przewóz podlega postanowieniom Konwencji CMR bez względu na jakąkolwiek przeciwną klauzulę.',

    CONSTRAINT FK_dokumenty_cmr_zlecenie_spedycyjne FOREIGN KEY (dc_id_zlecenia) REFERENCES zlecenie_spedycyjne(zs_id)
);