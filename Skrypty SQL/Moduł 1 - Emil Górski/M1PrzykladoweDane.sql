
-- 1. STATUSY ZASOBÓW
insert into status_zasobow (sz_nazwa_statusu) values ('dostępny');
insert into status_zasobow (sz_nazwa_statusu) values ('w trasie');
insert into status_zasobow (sz_nazwa_statusu) values ('w naprawie');
insert into status_zasobow (sz_nazwa_statusu) values ('wycofany');
insert into status_zasobow (sz_nazwa_statusu) values ('rezerwowy');
insert into status_zasobow (sz_nazwa_statusu) values ('oczekuje na serwis');
insert into status_zasobow (sz_nazwa_statusu) values ('szkoda całkowita');

-- 2. TYPY NACZEP
insert into typ_naczepy (tn_nazwa_typu, tn_ladownosc_ton) values ('chłodnia standard', 22.50);
insert into typ_naczepy (tn_nazwa_typu, tn_ladownosc_ton) values ('chłodnia doppelstock', 22.00);
insert into typ_naczepy (tn_nazwa_typu, tn_ladownosc_ton) values ('plandeka mega', 24.50);
insert into typ_naczepy (tn_nazwa_typu, tn_ladownosc_ton) values ('firanka standard', 24.00);
insert into typ_naczepy (tn_nazwa_typu, tn_ladownosc_ton) values ('cysterna paliwowa', 20.00);
insert into typ_naczepy (tn_nazwa_typu, tn_ladownosc_ton) values ('niskopodwoziowa 3-osie', 38.00);
insert into typ_naczepy (tn_nazwa_typu, tn_ladownosc_ton) values ('wywrotka aluminiowa', 18.50);
insert into typ_naczepy (tn_nazwa_typu, tn_ladownosc_ton) values ('podkontenerowa', 30.00);

-- 3. FIRMY UBEZPIECZENIOWE
insert into firmy_ubezpieczeniowe (fu_nazwa_firmy, fu_nip, fu_nr_telefonu) values ('pzu sa', '1234567890', '+48 22 111 22 33');
insert into firmy_ubezpieczeniowe (fu_nazwa_firmy, fu_nip, fu_nr_telefonu) values ('link4', '1098765432', '+48 22 444 55 66');
insert into firmy_ubezpieczeniowe (fu_nazwa_firmy, fu_nip, fu_nr_telefonu) values ('ergo hestia', '5271025230', '+48 58 555 66 77');
insert into firmy_ubezpieczeniowe (fu_nazwa_firmy, fu_nip, fu_nr_telefonu) values ('allianz polska', '5220005015', '+48 22 567 40 00');
insert into firmy_ubezpieczeniowe (fu_nazwa_firmy, fu_nip, fu_nr_telefonu) values ('warta sa', '5210420047', '+48 502 308 308');

-- 4. CZĘŚCI EKSPLOATACYJNE
insert into czesci_eksploatacyjne (ce_nazwa_czesci, ce_nr_katalogowy, ce_producent_czesci) values ('filtr oleju silnika d13', 'vo-445566', 'volvo parts');
insert into czesci_eksploatacyjne (ce_nazwa_czesci, ce_nr_katalogowy, ce_producent_czesci) values ('filtr paliwa separator', 'fs-7788', 'fleetguard');
insert into czesci_eksploatacyjne (ce_nazwa_czesci, ce_nr_katalogowy, ce_producent_czesci) values ('klocki hamulcowe przód', 'br-123-xyz', 'brembo');
insert into czesci_eksploatacyjne (ce_nazwa_czesci, ce_nr_katalogowy, ce_producent_czesci) values ('klocki hamulcowe tył', 'br-124-xyz', 'brembo');
insert into czesci_eksploatacyjne (ce_nazwa_czesci, ce_nr_katalogowy, ce_producent_czesci) values ('opona 315/70 r22.5 l3', 'mic-2024-tr', 'michelin');
insert into czesci_eksploatacyjne (ce_nazwa_czesci, ce_nr_katalogowy, ce_producent_czesci) values ('opona 385/65 r22.5 naczepa', 'bri-dur-a1', 'bridgestone');
insert into czesci_eksploatacyjne (ce_nazwa_czesci, ce_nr_katalogowy, ce_producent_czesci) values ('żarówka h7 24v longlife', 'osr-h7-24', 'osram');
insert into czesci_eksploatacyjne (ce_nazwa_czesci, ce_nr_katalogowy, ce_producent_czesci) values ('pasek wielorowkowy alternatora', 'pw-8pk-1200', 'gates');
insert into czesci_eksploatacyjne (ce_nazwa_czesci, ce_nr_katalogowy, ce_producent_czesci) values ('tarcza hamulcowa 430mm', 'th-sc-430', 'textar');
insert into czesci_eksploatacyjne (ce_nazwa_czesci, ce_nr_katalogowy, ce_producent_czesci) values ('akumulator 225ah 12v', 'va-225-truck', 'varta');
insert into czesci_eksploatacyjne (ce_nazwa_czesci, ce_nr_katalogowy, ce_producent_czesci) values ('płyn chłodniczy g12 truck', 'cool-g12-20', 'k2');
insert into czesci_eksploatacyjne (ce_nazwa_czesci, ce_nr_katalogowy, ce_producent_czesci) values ('olej silnikowy 10w40 e7', 'cast-10w40-200', 'castrol');

-- 5. MAGAZYN CZĘŚCI WŁASNY
insert into magazyn_czesci_wlasny (mcw_nazwa_magazynu, mcw_adres_magazynu, mcw_pojemnosc_magazynu) values ('magazyn główny łódź', 'ul. transportowa 10, łódź', 2000);
insert into magazyn_czesci_wlasny (mcw_nazwa_magazynu, mcw_adres_magazynu, mcw_pojemnosc_magazynu) values ('punkt serwisowy stryków', 'ul. logistyczna 5, stryków', 500);
insert into magazyn_czesci_wlasny (mcw_nazwa_magazynu, mcw_adres_magazynu, mcw_pojemnosc_magazynu) values ('magazyn opon warszawa', 'ul. spedytorów 44, warszawa', 800);

-- 6. MARKI POJAZDÓW
insert into marki_pojazdów (ma_id_marka, ma_nazwa_marki) values (1, 'volvo');
insert into marki_pojazdów (ma_id_marka, ma_nazwa_marki) values (2, 'scania');
insert into marki_pojazdów (ma_id_marka, ma_nazwa_marki) values (3, 'man');
insert into marki_pojazdów (ma_id_marka, ma_nazwa_marki) values (4, 'mercedes-benz');
insert into marki_pojazdów (ma_id_marka, ma_nazwa_marki) values (5, 'daf');
insert into marki_pojazdów (ma_id_marka, ma_nazwa_marki) values (6, 'renault');
insert into marki_pojazdów (ma_id_marka, ma_nazwa_marki) values (7, 'iveco');

-- 7. MODELE POJAZDÓW
insert into modele_pojazdow (mo_fk_id_marka, mo_nazwa_modelu) values (1, 'fh16 750');
insert into modele_pojazdow (mo_fk_id_marka, mo_nazwa_modelu) values (1, 'fh 500 i-save');
insert into modele_pojazdow (mo_fk_id_marka, mo_nazwa_modelu) values (2, 'r450 streamline');
insert into modele_pojazdow (mo_fk_id_marka, mo_nazwa_modelu) values (2, 's500 next gen');
insert into modele_pojazdow (mo_fk_id_marka, mo_nazwa_modelu) values (3, 'tgx 18.480');
insert into modele_pojazdow (mo_fk_id_marka, mo_nazwa_modelu) values (3, 'tgs 26.440');
insert into modele_pojazdow (mo_fk_id_marka, mo_nazwa_modelu) values (4, 'actros mp5');
insert into modele_pojazdow (mo_fk_id_marka, mo_nazwa_modelu) values (5, 'xf 106 480');
insert into modele_pojazdow (mo_fk_id_marka, mo_nazwa_modelu) values (6, 't high 480');
insert into modele_pojazdow (mo_fk_id_marka, mo_nazwa_modelu) values (7, 's-way 460');

-- 8. POJAZDY
insert into pojazd (po_fk_id_model, po_fk_id_typ_naczepy, po_fk_id_status, po_nr_rejestracyjny, po_nr_vin, po_rok_produkcji, po_aktualny_przebieg) values (1, 1, 1, 'EL 101AA', 'VNL1234567890ABCD', 2023, 145000);
insert into pojazd (po_fk_id_model, po_fk_id_typ_naczepy, po_fk_id_status, po_nr_rejestracyjny, po_nr_vin, po_rok_produkcji, po_aktualny_przebieg) values (2, 2, 2, 'EL 202BB', 'VNL22334455667788', 2024, 15000);
insert into pojazd (po_fk_id_model, po_fk_id_typ_naczepy, po_fk_id_status, po_nr_rejestracyjny, po_nr_vin, po_rok_produkcji, po_aktualny_przebieg) values (3, 3, 2, 'EL 303CC', 'SCA9876543210ZYXW', 2022, 280500);
insert into pojazd (po_fk_id_model, po_fk_id_typ_naczepy, po_fk_id_status, po_nr_rejestracyjny, po_nr_vin, po_rok_produkcji, po_aktualny_przebieg) values (4, 4, 1, 'EL 404DD', 'SCA11223344556677', 2023, 98000);
insert into pojazd (po_fk_id_model, po_fk_id_typ_naczepy, po_fk_id_status, po_nr_rejestracyjny, po_nr_vin, po_rok_produkcji, po_aktualny_przebieg) values (5, 5, 1, 'EL 505EE', 'MAN5544332211QQWW', 2021, 450000);
insert into pojazd (po_fk_id_model, po_fk_id_typ_naczepy, po_fk_id_status, po_nr_rejestracyjny, po_nr_vin, po_rok_produkcji, po_aktualny_przebieg) values (7, 6, 3, 'EL 606FF', 'MBZ00998877665544', 2020, 560000);
insert into pojazd (po_fk_id_model, po_fk_id_typ_naczepy, po_fk_id_status, po_nr_rejestracyjny, po_nr_vin, po_rok_produkcji, po_aktualny_przebieg) values (8, 7, 1, 'EL 707GG', 'DAF88776655443322', 2022, 310000);
insert into pojazd (po_fk_id_model, po_fk_id_typ_naczepy, po_fk_id_status, po_nr_rejestracyjny, po_nr_vin, po_rok_produkcji, po_aktualny_przebieg) values (9, 1, 1, 'EL 808HH', 'REN44556677889900', 2023, 115000);
insert into pojazd (po_fk_id_model, po_fk_id_typ_naczepy, po_fk_id_status, po_nr_rejestracyjny, po_nr_vin, po_rok_produkcji, po_aktualny_przebieg) values (10, 2, 5, 'EL 909II', 'IVE77889900112233', 2024, 5000);
insert into pojazd (po_fk_id_model, po_fk_id_typ_naczepy, po_fk_id_status, po_nr_rejestracyjny, po_nr_vin, po_rok_produkcji, po_aktualny_przebieg) values (2, 8, 1, 'EL 000JJ', 'VNL00112233445566', 2023, 128000);

-- 9. UBEZPIECZENIA POLISY
insert into ubezpieczenia_polisy (up_fk_id_pojazd, up_fk_id_firma, up_nr_polisy, up_data_od, up_data_do, up_koszt_polisy) values (1, 1, 'OC/AC/2024/001', '2024-01-01', '2024-12-31', 12500.00);
insert into ubezpieczenia_polisy (up_fk_id_pojazd, up_fk_id_firma, up_nr_polisy, up_data_od, up_data_do, up_koszt_polisy) values (2, 2, 'POL/998/2024/LX', '2024-03-15', '2025-03-14', 11200.50);
insert into ubezpieczenia_polisy (up_fk_id_pojazd, up_fk_id_firma, up_nr_polisy, up_data_od, up_data_do, up_koszt_polisy) values (3, 3, 'EH/TRUCK/2024/11', '2024-05-20', '2025-05-19', 13400.00);
insert into ubezpieczenia_polisy (up_fk_id_pojazd, up_fk_id_firma, up_nr_polisy, up_data_od, up_data_do, up_koszt_polisy) values (4, 4, 'AL/FLEET/4455/24', '2024-02-10', '2025-02-09', 10800.00);
insert into ubezpieczenia_polisy (up_fk_id_pojazd, up_fk_id_firma, up_nr_polisy, up_data_od, up_data_do, up_koszt_polisy) values (5, 5, 'W/2024/OCAC/990', '2024-08-01', '2025-07-31', 14200.00);
insert into ubezpieczenia_polisy (up_fk_id_pojazd, up_fk_id_firma, up_nr_polisy, up_data_od, up_data_do, up_koszt_polisy) values (6, 1, 'PZU/OC/K1/2024', '2024-11-01', '2025-10-31', 9500.00);
insert into ubezpieczenia_polisy (up_fk_id_pojazd, up_fk_id_firma, up_nr_polisy, up_data_od, up_data_do, up_koszt_polisy) values (7, 3, 'EH/FULL/7788/24', '2024-06-12', '2025-06-11', 12100.00);
insert into ubezpieczenia_polisy (up_fk_id_pojazd, up_fk_id_firma, up_nr_polisy, up_data_od, up_data_do, up_koszt_polisy) values (8, 2, 'L4/T/2024/0055', '2024-09-22', '2025-09-21', 11900.00);

-- 10. HISTORIA SERWISOWA
insert into historia_serwisowa (hs_fk_id_pojazd, hs_fk_id_czesc, hs_fk_id_magazyn, hs_data_serwisu, hs_opis_naprawy, hs_koszt_serwisu) values (1, 1, 1, '2024-02-10', 'wymiana oleju i filtrów przy przebiegu 140k', 1500.00);
insert into historia_serwisowa (hs_fk_id_pojazd, hs_fk_id_czesc, hs_fk_id_magazyn, hs_data_serwisu, hs_opis_naprawy, hs_koszt_serwisu) values (1, 3, 1, '2024-02-10', 'wymiana klocków hamulcowych przód', 2200.00);
insert into historia_serwisowa (hs_fk_id_pojazd, hs_fk_id_czesc, hs_fk_id_magazyn, hs_data_serwisu, hs_opis_naprawy, hs_koszt_serwisu) values (3, 5, 3, '2024-04-12', 'wymiana opon oś pędna (2 szt)', 4800.00);
insert into historia_serwisowa (hs_fk_id_pojazd, hs_fk_id_czesc, hs_fk_id_magazyn, hs_data_serwisu, hs_opis_naprawy, hs_koszt_serwisu) values (5, 10, 2, '2024-01-05', 'wymiana akumulatorów na nowe', 1800.00);
insert into historia_serwisowa (hs_fk_id_pojazd, hs_fk_id_czesc, hs_fk_id_magazyn, hs_data_serwisu, hs_opis_naprawy, hs_koszt_serwisu) values (7, 8, 1, '2024-05-20', 'wymiana pasków osprzętu silnika', 900.00);
insert into historia_serwisowa (hs_fk_id_pojazd, hs_fk_id_czesc, hs_fk_id_magazyn, hs_data_serwisu, hs_opis_naprawy, hs_koszt_serwisu) values (6, 9, 2, '2024-03-22', 'wymiana tarcz i klocków hamulcowych oś 2', 5500.00);
insert into historia_serwisowa (hs_fk_id_pojazd, hs_fk_id_czesc, hs_fk_id_magazyn, hs_data_serwisu, hs_opis_naprawy, hs_koszt_serwisu) values (8, 7, 1, '2024-02-15', 'wymiana żarówek i bezpieczników', 250.00);
insert into historia_serwisowa (hs_fk_id_pojazd, hs_fk_id_czesc, hs_fk_id_magazyn, hs_data_serwisu, hs_opis_naprawy, hs_koszt_serwisu) values (10, 1, 1, '2024-04-18', 'serwis olejowy okresowy', 1450.00);
insert into historia_serwisowa (hs_fk_id_pojazd, hs_fk_id_czesc, hs_fk_id_magazyn, hs_data_serwisu, hs_opis_naprawy, hs_koszt_serwisu) values (5, 11, 2, '2024-02-01', 'płukanie układu chłodzenia i wymiana płynu', 800.00);

-- 11. DOKUMENTY POJAZDU
insert into dokumenty_pojazdu (dp_fk_id_pojazd, dp_typ_dokumentu, dp_nr_dokumentu, dp_data_waznosci) values (1, 'dowód rejestracyjny', 'DR/AAA/112233', '2028-12-31');
insert into dokumenty_pojazdu (dp_fk_id_pojazd, dp_typ_dokumentu, dp_nr_dokumentu, dp_data_waznosci) values (1, 'certyfikat euro 6', 'CE/2023/101', '2030-01-01');
insert into dokumenty_pojazdu (dp_fk_id_pojazd, dp_typ_dokumentu, dp_nr_dokumentu, dp_data_waznosci) values (2, 'dowód rejestracyjny', 'DR/BBB/445566', '2029-03-10');
insert into dokumenty_pojazdu (dp_fk_id_pojazd, dp_typ_dokumentu, dp_nr_dokumentu, dp_data_waznosci) values (3, 'dowód rejestracyjny', 'DR/CCC/778899', '2027-05-20');
insert into dokumenty_pojazdu (dp_fk_id_pojazd, dp_typ_dokumentu, dp_nr_dokumentu, dp_data_waznosci) values (4, 'zezwolenie ponadnormatywne', 'ZEZ/2024/99', '2024-12-31');
insert into dokumenty_pojazdu (dp_fk_id_pojazd, dp_typ_dokumentu, dp_nr_dokumentu, dp_data_waznosci) values (5, 'dowód rejestracyjny', 'DR/DDD/112244', '2026-08-15');
insert into dokumenty_pojazdu (dp_fk_id_pojazd, dp_typ_dokumentu, dp_nr_dokumentu, dp_data_waznosci) values (6, 'dowód rejestracyjny', 'DR/EEE/990011', '2025-11-05');
insert into dokumenty_pojazdu (dp_fk_id_pojazd, dp_typ_dokumentu, dp_nr_dokumentu, dp_data_waznosci) values (7, 'atest haccp chłodnia', 'HACCP/2024/CH', '2025-06-30');

-- 12. KARTY PALIWOWE
insert into karty_paliwowe (kp_fk_id_pojazd, kp_nr_karty, kp_operator, kp_data_waznosci) values (1, '7000-1122-3344-5566', 'orlen floty', '2026-05-31');
insert into karty_paliwowe (kp_fk_id_pojazd, kp_nr_karty, kp_operator, kp_data_waznosci) values (2, '5000-9988-7766-5544', 'shell card', '2025-12-31');
insert into karty_paliwowe (kp_fk_id_pojazd, kp_nr_karty, kp_operator, kp_data_waznosci) values (3, '4000-1111-2222-3333', 'bp fleet', '2027-01-01');
insert into karty_paliwowe (kp_fk_id_pojazd, kp_nr_karty, kp_operator, kp_data_waznosci) values (4, 'UTA-4455-6677-8899', 'uta', '2026-08-31');
insert into karty_paliwowe (kp_fk_id_pojazd, kp_nr_karty, kp_operator, kp_data_waznosci) values (5, 'DKV-9900-1122-3344', 'dkv euro service', '2026-12-31');
insert into karty_paliwowe (kp_fk_id_pojazd, kp_nr_karty, kp_operator, kp_data_waznosci) values (6, '7000-1122-3344-9988', 'orlen floty', '2026-05-31');
insert into karty_paliwowe (kp_fk_id_pojazd, kp_nr_karty, kp_operator, kp_data_waznosci) values (7, '5000-1122-4455-6677', 'shell card', '2025-12-31');
insert into karty_paliwowe (kp_fk_id_pojazd, kp_nr_karty, kp_operator, kp_data_waznosci) values (8, '4000-9988-7766-1111', 'bp fleet', '2027-01-01');

-- 13. WYPOSAŻENIE POJAZDÓW
insert into wyposazenie_pojazdow (wp_fk_id_pojazd, wp_nazwa_sprzetu, wp_nr_seryjny_sprzetu) values (1, 'terminal gps', 'GPS-VOL-998-XX');
insert into wyposazenie_pojazdow (wp_fk_id_pojazd, wp_nazwa_sprzetu, wp_nr_seryjny_sprzetu) values (1, 'lodówka kabinowa', 'REF-2023-FH-01');
insert into wyposazenie_pojazdow (wp_fk_id_pojazd, wp_nazwa_sprzetu, wp_nr_seryjny_sprzetu) values (2, 'czytnik tachografu', 'TACHO-RD-44');
insert into wyposazenie_pojazdow (wp_fk_id_pojazd, wp_nazwa_sprzetu, wp_nr_seryjny_sprzetu) values (3, 'zestaw adr podstawowy', 'ADR-SET-009');
insert into wyposazenie_pojazdow (wp_fk_id_pojazd, wp_nazwa_sprzetu, wp_nr_seryjny_sprzetu) values (4, 'terminal gps', 'GPS-SCA-112-AA');
insert into wyposazenie_pojazdow (wp_fk_id_pojazd, wp_nazwa_sprzetu, wp_nr_seryjny_sprzetu) values (5, 'zestaw łańcuchów śniegowych', 'CHAIN-T-430');
insert into wyposazenie_pojazdow (wp_fk_id_pojazd, wp_nazwa_sprzetu, wp_nr_seryjny_sprzetu) values (6, 'terminal gps', 'GPS-MAN-001-EE');
insert into wyposazenie_pojazdow (wp_fk_id_pojazd, wp_nazwa_sprzetu, wp_nr_seryjny_sprzetu) values (7, 'lodówka kabinowa', 'REF-2022-MB-44');
insert into wyposazenie_pojazdow (wp_fk_id_pojazd, wp_nazwa_sprzetu, wp_nr_seryjny_sprzetu) values (8, 'czytnik tachografu', 'TACHO-RD-88');

-- 14. REJESTR WYPOŻYCZEŃ SPRZĘTU
insert into rejestr_wypożyczeń_Sprzętu (rws_fk_id_wyposazenie, rws_data_wypozyczenia, rws_data_zwrotu, rws_osoba_odpowiedzialna) values (1, '2024-01-01 08:00:00', null, 'jan kowalski');
insert into rejestr_wypożyczeń_Sprzętu (rws_fk_id_wyposazenie, rws_data_wypozyczenia, rws_data_zwrotu, rws_osoba_odpowiedzialna) values (3, '2024-03-20 10:00:00', '2024-03-25 16:00:00', 'adam nowak');
insert into rejestr_wypożyczeń_Sprzętu (rws_fk_id_wyposazenie, rws_data_wypozyczenia, rws_data_zwrotu, rws_osoba_odpowiedzialna) values (4, '2024-05-10 07:30:00', null, 'marek wiśniewski');
insert into rejestr_wypożyczeń_Sprzętu (rws_fk_id_wyposazenie, rws_data_wypozyczenia, rws_data_zwrotu, rws_osoba_odpowiedzialna) values (2, '2024-02-15 09:00:00', null, 'piotr zieliński');
insert into rejestr_wypożyczeń_Sprzętu (rws_fk_id_wyposazenie, rws_data_wypozyczenia, rws_data_zwrotu, rws_osoba_odpowiedzialna) values (5, '2024-04-18 12:00:00', '2024-04-20 18:00:00', 'robert lewandowski');
insert into rejestr_wypożyczeń_Sprzętu (rws_fk_id_wyposazenie, rws_data_wypozyczenia, rws_data_zwrotu, rws_osoba_odpowiedzialna) values (8, '2024-06-01 06:00:00', null, 'tomasz kot');

-- 15. PRZEGLĄDY POJAZDÓW
insert into przeglady_pojazdow (pp_fk_id_pojazd, pp_data_przegladu, pp_termin_nastepnego, pp_wynik_przegladu) values (1, '2024-01-15', '2025-01-15', 'pozytywny');
insert into przeglady_pojazdow (pp_fk_id_pojazd, pp_data_przegladu, pp_termin_nastepnego, pp_wynik_przegladu) values (2, '2024-03-10', '2025-03-10', 'pozytywny');
insert into przeglady_pojazdow (pp_fk_id_pojazd, pp_data_przegladu, pp_termin_nastepnego, pp_wynik_przegladu) values (3, '2023-11-20', '2024-11-20', 'pozytywny');
insert into przeglady_pojazdow (pp_fk_id_pojazd, pp_data_przegladu, pp_termin_nastepnego, pp_wynik_przegladu) values (4, '2024-02-25', '2025-02-25', 'pozytywny');
insert into przeglady_pojazdow (pp_fk_id_pojazd, pp_data_przegladu, pp_termin_nastepnego, pp_wynik_przegladu) values (5, '2023-08-15', '2024-08-15', 'pozytywny');
insert into przeglady_pojazdow (pp_fk_id_pojazd, pp_data_przegladu, pp_termin_nastepnego, pp_wynik_przegladu) values (6, '2023-10-05', '2024-10-05', 'negatywny - do naprawy');
insert into przeglady_pojazdow (pp_fk_id_pojazd, pp_data_przegladu, pp_termin_nastepnego, pp_wynik_przegladu) values (7, '2024-05-12', '2025-05-12', 'pozytywny');
insert into przeglady_pojazdow (pp_fk_id_pojazd, pp_data_przegladu, pp_termin_nastepnego, pp_wynik_przegladu) values (8, '2023-12-01', '2024-12-01', 'pozytywny');