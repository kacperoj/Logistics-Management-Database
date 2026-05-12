-- ======================================================
-- 1. SŁOWNIKI (STATUSY, JEDNOSTKI, OPERACJE, SKŁADY)
-- ======================================================
SET NOCOUNT ON;

INSERT INTO status_zlecenia (sz_nazwa_statusu) VALUES 
('Nowe'), ('Oczekuje na załadunek'), ('W trasie'), ('Przeładunek'), 
('Oczekiwanie na odprawę'), ('Dostarczone'), ('Anulowane'), ('Reklamacja w toku');

INSERT INTO jednostki_logistyczne (jl_kod_jednostki, jl_nazwa, jl_waga_maksymalna_kg) VALUES 
('EPAL', 'Europaleta Standard', 1500.00),
('IND', 'Paleta Przemysłowa 1200x1000', 1200.00),
('CONT20', 'Kontener 20 stóp', 28000.00),
('CONT40', 'Kontener 40 stóp', 30000.00),
('TANK', 'Cysterna spożywcza', 24000.00),
('BIGB', 'Big Bag 1000kg', 1100.00);

INSERT INTO typ_operacji (to_nazwa_operacji) VALUES 
('Załadunek pierwotny'), ('Transport drogowy'), ('Transport morski'), 
('Postój techniczny'), ('Przeładunek cross-dock'), ('Rozładunek końcowy');

INSERT INTO sklad_sprzetu (ss_nazwa_skladu, ss_opis) VALUES 
('HUB Warszawa', 'Główne centrum logistyczne PL'),
('HUB Berlin', 'Punkt konsolidacyjny DE'),
('Port Gdańsk - Terminal', 'Obsługa ładunków morskich'),
('Depot Rotterdam', 'Logistyka portowa NL'),
('Magazyn Lyon', 'Dystrybucja FR'),
('Terminal Mediolan', 'Obsługa południowa IT');

-- ======================================================
-- 2. KONTRAHENCI I LOKALIZACJE (DANE GEOGRAFICZNE)
-- ======================================================

INSERT INTO kontrahenci (ko_nazwa, ko_nip, ko_adres_siedziby) VALUES 
('Global Trade Sp. z o.o.', '5220001122', 'Al. Jerozolimskie 100, Warszawa'),
('Deutsche Transport AG', 'DE12345678', 'Kurfürstendamm 20, Berlin'),
('Holland Logistics BV', 'NL99887766', 'Coolsingel 5, Rotterdam'),
('Polski Cukier S.A.', '6760004455', 'ul. Cukrowa 1, Toruń'),
('Auto Parts Italia', 'IT55443322', 'Via Roma 12, Turyn'),
('Nordic Fish AB', 'SE11223344', 'Hamngatan 4, Sztokholm'),
('Tech Components Ltd', 'GB88776655', 'Oxford Street 50, Londyn'),
('Wine Export France', 'FR44556677', 'Rue de Rivoli 1, Paryż');

INSERT INTO lokalizacja_transportowa (lt_nazwa_lokalizacji, lt_adres, lt_kod_pocztowy, lt_miejscowosc, lt_kraj) VALUES 
('Magazyn Centralny Warszawa', 'ul. Poznańska 50', '05-800', 'Ożarów Maz.', 'Polska'),
('Centrum Logistyczne Stryków', 'ul. Logistyczna 1', '95-010', 'Stryków', 'Polska'),
('Port Gdynia Cargo', 'ul. Kwiatkowskiego 1', '81-127', 'Gdynia', 'Polska'),
('Warehouse Berlin-East', 'Gewerbepark 4', '10115', 'Berlin', 'Niemcy'),
('Munich Logistics Hub', 'Flughafenallee 1', '80331', 'Monachium', 'Niemcy'),
('Rotterdam Port T1', 'Maasvlakte 500', '3000', 'Rotterdam', 'Holandia'),
('Paris Distribution Center', 'Boulevard Haussmann 10', '75001', 'Paryż', 'Francja'),
('Milan South Depot', 'Via Dante 5', '20121', 'Mediolan', 'Włochy'),
('Barcelona Port Terminal', 'Carrer de Mallorca 1', '08001', 'Barcelona', 'Hiszpania'),
('Prague Cargo Point', 'Wilsonova 8', '11000', 'Praga', 'Czechy');

-- ======================================================
-- 3. ZLECENIA I SZCZEGÓŁY (MASOWE)
-- ======================================================

-- Zlecenie 1: Warszawa -> Berlin (Elektronika)
INSERT INTO zlecenie_spedycyjne (zs_id_kontrahenta, zs_id_pracownika, zs_id_statusu, zs_numer_zlecenia, zs_data_utworzenia) 
VALUES (1, 10, 6, 'ZS/2026/01/101', '2026-01-10 08:30:00');
INSERT INTO szczegoly_spedycyjne (ssp_id_zlecenia, ssp_id_start_lokalizacja, ssp_id_koniec_lokalizacja, ssp_planowana_data_startu, ssp_planowana_data_konca, ssp_rzeczywista_data_startu, ssp_rzeczywista_data_konca)
VALUES (1, 1, 4, '2026-01-12 08:00:00', '2026-01-13 14:00:00', '2026-01-12 08:15:00', '2026-01-13 13:45:00');

-- Zlecenie 2: Toruń -> Paryż (Produkty spożywcze)
INSERT INTO zlecenie_spedycyjne (zs_id_kontrahenta, zs_id_pracownika, zs_id_statusu, zs_numer_zlecenia, zs_data_utworzenia) 
VALUES (4, 11, 3, 'ZS/2026/01/102', '2026-01-11 10:00:00');
INSERT INTO szczegoly_spedycyjne (ssp_id_zlecenia, ssp_id_start_lokalizacja, ssp_id_koniec_lokalizacja, ssp_planowana_data_startu, ssp_planowana_data_konca, ssp_rzeczywista_data_startu)
VALUES (2, 2, 7, '2026-01-14 06:00:00', '2026-01-16 18:00:00', '2026-01-14 06:10:00');

-- Zlecenie 3: Rotterdam -> Gdynia (Kontenery)
INSERT INTO zlecenie_spedycyjne (zs_id_kontrahenta, zs_id_pracownika, zs_id_statusu, zs_numer_zlecenia, zs_data_utworzenia) 
VALUES (3, 12, 1, 'ZS/2026/01/103', '2026-01-12 15:45:00');
INSERT INTO szczegoly_spedycyjne (ssp_id_zlecenia, ssp_id_start_lokalizacja, ssp_id_koniec_lokalizacja, ssp_planowana_data_startu, ssp_planowana_data_konca)
VALUES (3, 6, 3, '2026-01-20 09:00:00', '2026-01-25 12:00:00');

-- Zlecenie 4: Turyn -> Monachium (Części samochodowe)
INSERT INTO zlecenie_spedycyjne (zs_id_kontrahenta, zs_id_pracownika, zs_id_statusu, zs_numer_zlecenia, zs_data_utworzenia) 
VALUES (5, 10, 6, 'ZS/2026/01/104', '2026-01-13 09:15:00');
INSERT INTO szczegoly_spedycyjne (ssp_id_zlecenia, ssp_id_start_lokalizacja, ssp_id_koniec_lokalizacja, ssp_planowana_data_startu, ssp_planowana_data_konca, ssp_rzeczywista_data_startu, ssp_rzeczywista_data_konca)
VALUES (4, 8, 5, '2026-01-15 07:00:00', '2026-01-16 10:00:00', '2026-01-15 07:00:00', '2026-01-16 12:30:00');

-- ======================================================
-- 4. ŁADUNKI (POWIĄZANE ZE SZCZEGÓŁAMI)
-- ======================================================

INSERT INTO ladunki (la_id_szczegolow_spedycyjnych, la_id_jednostki_logistycznej, la_opis_towaru, la_ilosc, la_waga_calkowita_kg) VALUES 
(1, 1, 'Telefony komórkowe', 33, 4200.00), -- Do zlecenia 1
(1, 1, 'Laptopy', 10, 1500.00),           -- Do zlecenia 1
(2, 6, 'Cukier biały (BigBag)', 20, 21000.00), -- Do zlecenia 2
(3, 3, 'Opony przemysłowe', 1, 18000.00), -- Do zlecenia 3
(4, 2, 'Skrzynie biegów', 24, 8500.00);   -- Do zlecenia 4

-- ======================================================
-- 5. ETAPY TRASY I DOKUMENTY CMR
-- ======================================================

INSERT INTO etapy_trasy (et_id_szczegolow_spedycyjnych, et_id_start_lokalizacja, et_id_koniec_lokalizacja, et_id_skladu_sprzetu, et_id_typu_operacji, et_czas_rozpoczecia, et_czas_zakonczenia) VALUES 
(1, 1, 2, 1, 1, '2026-01-12 08:15:00', '2026-01-12 10:00:00'), -- Załadunek w Warszawie
(1, 2, 4, 2, 2, '2026-01-12 10:30:00', '2026-01-13 13:45:00'), -- Transport do Berlina
(4, 8, 5, 6, 2, '2026-01-15 07:00:00', '2026-01-16 12:30:00'); -- Turyn -> Monachium

INSERT INTO dokumenty_cmr (dc_id_zlecenia, dc_numer_serii_cmr, dc_miejsce_wystawienia, dc_czy_adr, dc_koszty_nadawca, dc_waluta) VALUES 
(1, 'CMR/PL/2026/001', 'Warszawa', 0, 1500.00, 'PLN'),
(2, 'CMR/PL/2026/002', 'Toruń', 0, 2200.00, 'EUR'),
(4, 'CMR/IT/2026/088', 'Turyn', 1, 1800.00, 'EUR');

-- ======================================================
-- 6. REKLAMACJE I ZDARZENIA (DLA ANALITYKI JAKOŚCI)
-- ======================================================

INSERT INTO zdarzenia_drogowe (zd_id_etapu_trasy, zd_opis_zdarzenia, zd_data_zdarzenia, zd_wplyw_na_czas_minuty) VALUES 
(2, 'Kontrola graniczna - wzmożone sprawdzenia', '2026-01-12 22:00:00', 120),
(3, 'Wypadek na przełęczy Brenner - objazd', '2026-01-15 14:00:00', 150);

INSERT INTO reklamacje_kontraktowe (rk_id_zlecenie_spedycyjne, rk_data_zgloszenia, rk_opis_reklamacji, rk_status_reklamacji) VALUES 
(4, '2026-01-17 09:00:00', 'Opóźnienie dostawy powyżej 2 godzin, uszkodzone opakowanie jednej skrzyni', 'Otwarta');


