INSERT INTO TypNieobecnosci (tn_nazwa, tn_czy_platna) VALUES 
('Urlop wypoczynkowy', 1),
('Urlop na żądanie', 1),
('Zwolnienie lekarskie (L4)', 1),
('Urlop bezpłatny', 0),
('Urlop okolicznościowy', 1),
('Opieka nad dzieckiem', 1),
('Urlop macierzyński/tacierzyński', 1),
('Urlop wychowawczy', 0),
('Szkolenie/Delegacja', 1),
('Nieobecność nieusprawiedliwiona', 0);
GO

INSERT INTO Dzial (dz_nazwa, dz_opis)
VALUES 
('IT', 'Dział odpowiedzialny za systemy informatyczne i infrastrukturę'),
('HR', 'Dział kadr i zarządzania zasobami ludzkimi'),
('Finanse', 'Obsługa finansów, księgowość i budżetowanie'),
('Logistyka', 'Zarządzanie transportem i łańcuchem dostaw'),
('Sprzedaż', 'Dział sprzedaży i obsługi klienta'),
('Produkcja', 'Realizacja procesów produkcyjnych'),
('Marketing', 'Promocja, reklama i komunikacja marki');

INSERT INTO Stanowisko (st_nazwa, st_czy_kierowca)
VALUES 
('Administrator systemów', 0),
('Specjalista HR', 0),
('Księgowy', 0),
('Kierownik działu', 0),
('Magazynier', 0),
('Kierowca krajowy', 1),
('Kierowca międzynarodowy', 1),
('Mechanik', 0),
('Kierownik Logistyki', 0);

INSERT INTO RodzajUprawnien (ru_nazwa, ru_alert_dni_przed) VALUES 
('Prawo Jazdy kat. C+E', 60),      
('Karta Kierowcy', 30),
('Szkolenie BHP - Okresowe', 14),
('Uprawnienia na wózki widłowe', 30),
('Badania Psychotechniczne', 21),
('Kwalifikacja wstępna/przyspieszona', 90);
GO

INSERT INTO Pracownik (
    pr_imie, pr_nazwisko, pr_pesel, pr_email, pr_nr_telefon, 
    pr_data_urodzenia, pr_data_zatrudnienia, pr_data_zwolnienia, 
    pr_czy_aktywny, st_id_stanowisko, dz_id_dzial
) VALUES 
('Jan', 'Kowalski', '85011244556', 'j.kowalski@firma.pl', '601202303', '1985-01-12', '2020-05-10', NULL, 1, 6, 4),
('Andrzej', 'Duda', '78052011223', 'a.duda@firma.pl', '605303404', '1978-05-20', '2019-02-15', NULL, 1, 6, 4),      
('Marek', 'Nowak', '92031577889', 'm.nowak@firma.pl', '701404505', '1992-03-15', '2021-08-01', NULL, 1, 6, 4),    
('Robert', 'Lewandowski', '88082199001', 'r.lewy@firma.pl', '500100200', '1988-08-21', '2022-01-10', NULL, 1, 7, 4), 
('Krzysztof', 'Piątek', '95070122334', 'k.piatek@firma.pl', '500200300', '1995-07-01', '2023-03-12', NULL, 1, 7, 4), 
('Tomasz', 'Müller', '82091355667', 't.muller@firma.pl', '500300400', '1982-09-13', '2018-11-20', NULL, 1, 7, 4),    
('Anna', 'Zielińska', '90041233445', 'a.zielinska@firma.pl', '801901101', '1990-04-12', '2020-01-15', NULL, 1, 9, 4), 
('Adam', 'Admin', '89010155667', 'a.admin@firma.pl', '555444333', '1989-01-01', '2021-01-01', NULL, 1, 1, 1),      
('Beata', 'Kadrowa', '70121088776', 'b.kadrowa@firma.pl', '600100200', '1970-12-10', '2015-06-01', NULL, 1, 2, 2),  
('Magdalena', 'Bąk', '94022811224', 'm.bak@firma.pl', '720300400', '1994-02-28', '2022-09-01', NULL, 1, 2, 2),      
('Piotr', 'Księgowy', '83110544332', 'p.ksiegowy@firma.pl', '660111222', '1983-11-05', '2017-03-10', NULL, 1, 3, 3),
('Grzegorz', 'Klucz', '87061599887', 'g.klucz@firma.pl', '602702802', '1987-06-15', '2020-10-01', NULL, 1, 8, 6),  
('Mariusz', 'Pudzilla', '77020733445', 'm.pudzilla@firma.pl', '505606707', '1977-02-07', '2022-05-20', NULL, 1, 5, 6), 
('Stefan', 'Odejście', '65031022110', 's.odejscie@firma.pl', NULL, '1965-03-10', '2010-01-01', '2024-12-31', 0, 6, 4), 
('Ewa', 'Była', '93121200998', 'e.byla@firma.pl', NULL, '1993-12-12', '2021-06-01', '2025-02-28', 0, 5, 6);         
GO
--------
-- 1. ADRESY (Poprawione ID z 38-52 na 1-15)
INSERT INTO Adres (ad_typ_adresu, ad_ulica, ad_nr_domu, ad_nr_lokalu, ad_kod_pocztowy, ad_miasto, ad_kraj, ad_czy_aktualny, pr_id_pracownik)
VALUES  
('Zamieszkania', 'Polna', '12', '4', '00-001', 'Warszawa', 'Polska', 1, 1),
('Korespondencyjny', 'Jasna', '5', NULL, '00-002', 'Warszawa', 'Polska', 1, 1),
('Zamieszkania', 'Krakowska', '1', NULL, '31-001', 'Kraków', 'Polska', 1, 2),
('Zamieszkania', 'Główna', '44', '12', '50-100', 'Wrocław', 'Polska', 1, 3),
('Zamieszkania', 'Sportowa', '9', NULL, '01-234', 'Warszawa', 'Polska', 1, 4),
('Zamieszkania', 'Słoneczna', '10', NULL, '20-100', 'Lublin', 'Polska', 1, 5),
('Zamieszkania', 'Leśna', '2', '1', '80-200', 'Gdańsk', 'Polska', 1, 6),
('Zamieszkania', 'Wiejska', '15', NULL, '00-900', 'Warszawa', 'Polska', 1, 7),
('Zamieszkania', 'Długa', '100', '5', '60-300', 'Poznań', 'Polska', 1, 8),
('Zamieszkania', 'Krótka', '3', NULL, '40-001', 'Katowice', 'Polska', 1, 9),
('Zamieszkania', 'Boczna', '7', '2', '25-500', 'Kielce', 'Polska', 1, 10),
('Zamieszkania', 'Morska', '12', NULL, '81-300', 'Gdynia', 'Polska', 1, 11),
('Zamieszkania', 'Górska', '55', NULL, '34-500', 'Zakopane', 'Polska', 1, 12),
('Zamieszkania', 'Lipowa', '8', '3', '15-001', 'Białystok', 'Polska', 1, 13),
('Zamieszkania', 'Parkowa', '1', NULL, '30-100', 'Kraków', 'Polska', 1, 14),
('Zamieszkania', 'Cicha', '4', '4', '61-100', 'Poznań', 'Polska', 1, 15);
GO

-- 2. KONTA BANKOWE
INSERT INTO KontoBankowe (kb_numer_konta, kb_nazwa_banku, kb_waluta, kb_czy_glowne, kb_czy_aktywne, pr_id_pracownik)
VALUES  
('12345678901234567890123456', 'PKO BP', 'PLN', 1, 1, 1),
('88888888888888888888888888', 'mBank', 'PLN', 0, 1, 1), 
('98765432109876543210987654', 'ING', 'PLN', 1, 1, 2),
('11111111111111111111111111', 'PKO BP', 'PLN', 1, 1, 3),
('22222222222222222222222222', 'Santander', 'PLN', 1, 1, 4),
('33333333333333333333333333', 'Pekao SA', 'PLN', 1, 1, 5),
('44444444444444444444444444', 'Alior Bank', 'PLN', 1, 1, 6),
('55555555555555555555555555', 'PKO BP', 'PLN', 1, 1, 7);
GO

-- 3. SKANY DOKUMENTÓW (Zmienione ścieżki i pr_id)
INSERT INTO SkanDokumentu (sd_nazwa_pliku, sd_typ_dokumentu, sd_sciezka_pliku, sd_data_dodania, pr_id_pracownik)
VALUES  
('uop_kowalski_2020.pdf', 'Umowa', '/dokumenty/umowy/1/', GETDATE(), 1),
('prawo_jazdy_kowalski.jpg', 'Prawo Jazdy', '/dokumenty/uprawnienia/1/', GETDATE(), 1),
('karta_kier_kowalski.jpg', 'Karta Kierowcy', '/dokumenty/uprawnienia/1/', GETDATE(), 1),
('uop_duda_2019.pdf', 'Umowa', '/dokumenty/umowy/2/', GETDATE(), 2),
('prawo_jazdy_duda.jpg', 'Prawo Jazdy', '/dokumenty/uprawnienia/2/', GETDATE(), 2),
('uop_nowak_2021.pdf', 'Umowa', '/dokumenty/umowy/3/', GETDATE(), 3),
('uop_lewandowski_2022.pdf', 'Umowa', '/dokumenty/umowy/4/', GETDATE(), 4),
('prawo_jazdy_lewy.jpg', 'Prawo Jazdy', '/dokumenty/uprawnienia/4/', GETDATE(), 4),
('uop_piatek_2023.pdf', 'Umowa', '/dokumenty/umowy/5/', GETDATE(), 5),
('uop_muller_2018.pdf', 'Umowa', '/dokumenty/umowy/6/', GETDATE(), 6);
GO

-- 4. UPRAWNIENIA (Klucze sd_id_skan_dokumentu muszą istnieć!)
INSERT INTO UprawnieniePracownika (up_numer_dokumentu, up_organ_wydajacy, up_data_wydania, up_data_waznosci, up_uwagi, pr_id_pracownik, ru_id_rodzaj_uprawnienia, sd_id_skan_dokumentu) 
VALUES  
('DL12345/20', 'Urząd Miasta Warszawa', '2020-05-10', '2025-05-10', NULL, 1, 1, 2),
('DK67890/20', 'PWPW', '2020-05-10', '2025-05-10', NULL, 1, 2, 3),
('DL99887/19', 'Urząd Miasta Kraków', '2019-02-15', '2024-02-15', NULL, 2, 1, 5),
('PSYCH/2023', 'Pracownia Psychologiczna', '2023-01-01', '2028-01-01', 'Badanie okresowe', 2, 5, 4),
('DL55443/21', 'Urząd Miasta Wrocław', '2021-08-01', '2026-08-01', NULL, 3, 1, 6),
('DL11111/22', 'Urząd Miasta Warszawa', '2022-01-10', '2027-01-10', NULL, 4, 1, 8),
('DK22222/22', 'PWPW', '2022-01-10', '2027-01-10', NULL, 4, 2, 7),
('DL33333/23', 'Urząd Miasta Lublin', '2023-03-12', '2028-03-12', NULL, 5, 1, 9),
('DL44444/18', 'Urząd Miasta Gdańsk', '2018-11-20', '2023-11-20', NULL, 6, 1, 10),
('BHP/2024/001', 'Firma Szkoleniowa BHP', '2024-01-15', '2025-01-15', 'Szkolenie biurowe', 7, 3, 1),
('BHP/2024/002', 'Firma Szkoleniowa BHP', '2024-02-01', '2025-02-01', 'Szkolenie biurowe', 8, 3, 1),
('MECH/001/20', 'SEP', '2020-10-01', '2030-10-01', 'Uprawnienia elektryczne', 12, 3, 1),
('WW/2022/01', 'UDT', '2022-05-20', '2027-05-20', 'Wózki jezdniowe', 13, 4, 1);
GO

-- 5. BADANIA I SZKOLENIA
INSERT INTO BadanieISzkolenie (bs_typ, bs_data_wykonania, bs_data_waznosci, bs_osoba_wydajaca, pr_id_pracownik, sd_id_skan_dokumentu) 
VALUES  
('Badanie okresowe', '2023-05-10', '2026-05-10', 'dr n. med. Jan Mariański', 1, NULL),
('Szkolenie BHP', '2023-05-11', '2024-05-11', 'Instruktor BHP Kowalski', 1, NULL),
('Badanie okresowe', '2022-02-15', '2025-02-15', 'dr n. med. Jan Mariański', 2, NULL),
('Badanie wstępne', '2021-08-01', '2024-08-01', 'dr n. med. Jan Mariański', 3, NULL),
('Badanie okresowe', '2024-01-10', '2027-01-10', 'dr n. med. Anna Nowacka', 4, NULL),
('Szkolenie BHP', '2024-01-11', '2025-01-11', 'Specjalista BHP Nowak', 4, NULL),
('Badanie wstępne', '2023-03-12', '2026-03-12', 'dr n. med. Anna Nowacka', 5, NULL),
('Badanie okresowe', '2023-11-20', '2026-11-20', 'dr n. med. Jan Mariański', 6, NULL),
('Szkolenie BHP', '2024-01-15', '2025-01-15', 'BHP-SERWIS Sp. z o.o.', 7, NULL),
('Badanie okresowe', '2024-02-01', '2027-02-01', 'Centrum Medycyny Pracy', 8, NULL),
('Badanie okresowe', '2022-09-01', '2025-09-01', 'dr n. med. Jan Mariański', 10, NULL),
('Badanie okresowe', '2023-10-01', '2026-10-01', 'dr n. med. Anna Nowacka', 12, NULL),
('Badanie wstępne', '2022-05-20', '2025-05-20', 'Centrum Medycyny Pracy', 13, NULL);
GO

-- 6. LIMIT URLOPU
INSERT INTO LimitUrlopu (lu_rok, lu_limit_bazowy, lu_dni_przeniesione, tn_id_typ_nieobecnosci, pr_id_pracownik)
VALUES  
(2026, 26, 5, 1, 1), 
(2026, 4, 0, 2, 1), 
(2026, 26, 0, 1, 2),
(2026, 4, 0, 2, 2),
(2026, 26, 2, 1, 3),
(2026, 4, 0, 2, 3),
(2026, 26, 10, 1, 4),
(2026, 4, 0, 2, 4),
(2026, 20, 0, 1, 5),
(2026, 4, 0, 2, 5),
(2026, 26, 0, 1, 6),
(2026, 26, 1, 1, 7),
(2026, 26, 0, 1, 8),
(2026, 26, 8, 1, 9),
(2026, 20, 0, 1, 10),
(2026, 26, 0, 1, 11),
(2026, 26, 3, 1, 12),
(2026, 26, 0, 1, 13),
(2026, 0, 0, 1, 14),
(2026, 0, 0, 1, 15);
GO

-- 7. NIEOBECNOSC
INSERT INTO Nieobecnosc (nb_data_od, nb_data_do, nb_status, tn_id_typ_nieobecnosci, pr_id_pracownik, pr_id_pracownik_zastepca)  
VALUES  
('2026-06-01', '2026-06-14', 'Zatwierdzony', 1, 1, 2),
('2026-08-03', '2026-08-03', 'Zatwierdzony', 2, 1, 2),
('2026-07-10', '2026-07-24', 'Zatwierdzony', 1, 2, 3),
('2026-05-04', '2026-05-08', 'Zatwierdzony', 3, 3, 1),
('2026-01-12', '2026-01-26', 'Zatwierdzony', 1, 4, 5),
('2026-09-14', '2026-09-18', 'Oczekujący', 1, 5, 6),
('2026-03-02', '2026-03-03', 'Zatwierdzony', 5, 7, 9),
('2026-11-02', '2026-11-06', 'Zatwierdzony', 9, 8, 11),
('2026-05-18', '2026-05-22', 'Zatwierdzony', 1, 10, 9),
('2026-12-21', '2026-12-31', 'Zatwierdzony', 1, 12, 13),
('2026-10-05', '2026-10-09', 'Zatwierdzony', 4, 13, 12);
GO

-- 8. EWIDENCJA
INSERT INTO EwidencjaCzasuPracy (ec_data, ec_godziny_pracy, ec_godziny_dyzuru, ec_nadgodziny_50, ec_nadgodziny_100, ec_godziny_nocne, ec_czy_z_importu, ec_uwagi, pr_id_pracownik)
VALUES  
('2026-05-04', 9.00, 4.00, 1.00, 0.00, 0.00, 0, 'Trasa Warszawa-Gdańsk', 1),
('2026-05-05', 8.00, 2.00, 0.00, 0.00, 0.00, 0, NULL, 1),
('2026-05-04', 10.00, 2.00, 2.00, 0.00, 4.00, 1, 'Import z tachografu', 4),
('2026-05-05', 9.50, 1.00, 1.50, 0.00, 2.00, 1, 'Import z tachografu', 4),
('2026-05-04', 8.00, 0.00, 0.00, 0.00, 0.00, 0, 'Praca biurowa', 8),
('2026-05-05', 8.00, 0.00, 0.00, 0.00, 0.00, 0, NULL, 8),
('2026-05-04', 10.00, 0.00, 2.00, 0.00, 0.00, 0, 'Zamknięcie miesiąca', 11),
('2026-05-05', 8.00, 0.00, 0.00, 0.00, 0.00, 0, NULL, 11),
('2026-05-04', 8.00, 4.00, 0.00, 0.00, 0.00, 0, 'Naprawa na wyjeździe', 12),
('2026-05-05', 6.00, 12.00, 0.00, 0.00, 0.00, 0, 'Oczekiwanie na części', 12),
('2026-05-03', 8.00, 0.00, 0.00, 8.00, 0.00, 0, 'Inwentaryzacja niedzielna', 13),
('2026-05-04', 8.00, 0.00, 0.00, 0.00, 0.00, 0, NULL, 13),
('2026-05-04', 8.00, 2.00, 0.00, 0.00, 0.00, 0, 'Planowanie transportów', 7);
GO

-- 9. UMOWA (Musisz dodać to PRZED Wynagrodzeniami, bo Wynagrodzenie potrzebuje um_id)
INSERT INTO Umowa (um_nr_umowy, um_typ_umowy, um_data_od, um_data_do, um_stawka_godzinowa, um_wynagrodzenie_brutto, um_waluta, um_etat, pr_id_pracownik, sd_id_skan_dokumentu) 
VALUES  
('UOP/2020/05/1', 'Umowa o pracę', '2020-05-10', NULL, 50.60, 8500.00, 'PLN', 1.00, 1, 1),
('UOP/2019/02/2', 'Umowa o pracę', '2019-02-15', NULL, 52.38, 8800.00, 'PLN', 1.00, 2, 4),
('UOP/2021/08/3', 'Umowa o pracę', '2021-08-01', NULL, 50.00, 8400.00, 'PLN', 1.00, 3, 6),
('UOP/2022/01/4', 'Umowa o pracę', '2022-01-10', NULL, 58.33, 9800.00, 'PLN', 1.00, 4, 7),
('UOP/2023/03/5', 'Umowa o pracę', '2023-03-12', NULL, 57.14, 9600.00, 'PLN', 1.00, 5, 9),
('UOP/2018/11/6', 'Umowa o pracę', '2018-11-20', NULL, 60.71, 10200.00, 'PLN', 1.00, 6, 10),
('UOP/2020/01/7', 'Umowa o pracę', '2020-01-15', NULL, 41.67, 7000.00, 'PLN', 1.00, 7, NULL),
('UOP/2021/01/8', 'Umowa o pracę', '2021-01-01', NULL, 38.69, 6500.00, 'PLN', 1.00, 8, NULL),
('UOP/2015/06/9', 'Umowa o pracę', '2015-06-01', NULL, 37.50, 6300.00, 'PLN', 1.00, 9, NULL),
('UOP/2022/09/10', 'Umowa o pracę', '2022-09-01', NULL, 44.64, 7500.00, 'PLN', 1.00, 10, NULL),
('UOP/2017/03/11', 'Umowa o pracę', '2017-03-10', NULL, 42.86, 3600.00, 'PLN', 0.50, 11, NULL),
('UOP/2020/10/12', 'Umowa o pracę', '2020-10-01', NULL, 38.46, 4800.00, 'PLN', 0.75, 12, NULL),
('UOP/2022/05/13', 'Umowa o pracę', '2022-05-20', NULL, 65.48, 11000.00, 'PLN', 1.00, 13, NULL),
('UOP/2010/01/14', 'Umowa o pracę', '2010-01-01', '2024-12-31', 48.81, 8200.00, 'PLN', 1.00, 14, NULL),
('UZ/2021/06/15', 'Umowa zlecenie', '2021-06-01', '2025-02-28', 41.67, 7000.00, 'PLN', 1.00, 15, NULL);
GO

-- 10. WYNAGRODZENIE
INSERT INTO Wynagrodzenie (wn_rok, wn_mieisac, wn_kwota_netto, wn_kwota_brutto, wn_data_wyplaty, wn_status, pr_id_pracownik, kb_id_konto_bankowe, um_id_umowa)
VALUES
(2025, 3, 6200.00, 8500.00, '2025-03-28', 'Wyplacone', 1, 1, 1),
(2025, 3, 6400.00, 8800.00, '2025-03-28', 'Wyplacone', 2, 3, 2),
(2025, 3, 6100.00, 8400.00, '2025-03-28', 'Wyplacone', 3, 4, 3),
(2025, 3, 7200.00, 9800.00, '2025-03-28', 'Wyplacone', 4, 5, 4),
(2025, 3, 7000.00, 9600.00, '2025-03-28', 'Wyplacone', 5, 6, 5),
(2025, 3, 7500.00, 10200.00, '2025-03-28', 'Wyplacone', 6, 7, 6),
(2025, 3, 5200.00, 7000.00, '2025-03-28', 'Wyplacone', 7, 8, 7),
(2025, 3, 4800.00, 6500.00, '2025-03-28', 'Wyplacone', 8, NULL, 8),
(2025, 3, 4700.00, 6300.00, '2025-03-28', 'Wyplacone', 9, NULL, 9),
(2025, 3, 5500.00, 7500.00, '2025-03-28', 'Wyplacone', 10, NULL, 10),
(2025, 3, 4300.00, 5800.00, '2025-03-28', 'Wyplacone', 11, NULL, 11),
(2025, 3, 4600.00, 6200.00, '2025-03-28', 'Wyplacone', 12, NULL, 12),
(2025, 3, 8000.00, 11000.00, '2025-03-28', 'Wyplacone', 13, NULL, 13),
(2024, 12, 6000.00, 8200.00, '2024-12-28', 'Wyplacone', 14, NULL, 14),
(2025, 2, 5200.00, 7000.00, '2025-02-28', 'Wyplacone', 15, NULL, 15);
GO

-- 11. PREMIA (Klucze wn_id muszą istnieć!)
INSERT INTO Premia (pm_kwota, pm_data_przyznania, pm_typ_premii, pm_opis, pm_czy_wyplacona, pr_id_pracownik, wn_id_wynagrodzenia)
VALUES  
(500.00, '2025-03-15', 'Uznaniowa', 'Wysoka wydajność w trasie', 1, 1, 1),
(600.00, '2025-03-15', 'Uznaniowa', 'Brak szkód w pojeździe', 1, 2, 2),
(1200.00, '2025-03-20', 'Projektowa', 'Wdrożenie nowego systemu', 1, 4, 4),
(450.00, '2025-03-10', 'Regulaminowa', 'Premia za obecność', 1, 7, 7),
(800.00, '2025-03-15', 'Uznaniowa', 'Optymalizacja kosztów', 1, 10, 10),
(300.00, '2025-03-15', 'Stała', 'Dodatek stażowy', 1, 13, 13),
(1000.00, '2025-02-15', 'Okolicznościowa', 'Jubileusz pracy', 1, 15, 15);
GO

-- 12. KARA
INSERT INTO Kara (kr_data_nalozenia, kr_kwota, kr_opis, kr_czy_potracona, pr_id_pracownik, wn_id_wynagrodzenia)
VALUES  
('2025-03-10', 200.00, 'Przekroczenie normy spalania', 1, 3, 3),
('2025-03-05', 150.00, 'Spóźnienie do pracy', 1, 5, 5),
('2025-03-12', 300.00, 'Uszkodzenie sprzętu biurowego', 1, 8, 8),
('2025-03-18', 500.00, 'Nieterminowe rozliczenie dokumentów', 1, 11, 11),
('2025-03-01', 100.00, 'Niedopełnienie procedur BHP', 1, 12, 12);
GO