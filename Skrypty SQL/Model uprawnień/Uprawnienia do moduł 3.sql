
CREATE ROLE Role_Logistyka;
CREATE ROLE Role_Kierowca;
GO



GRANT SELECT, INSERT, UPDATE ON zlecenie_spedycyjne TO Role_Logistyka;
GRANT SELECT, INSERT, UPDATE ON szczegoly_spedycyjne TO Role_Logistyka;
GRANT SELECT, INSERT, UPDATE ON ladunki TO Role_Logistyka;
GRANT SELECT, INSERT, UPDATE ON etapy_trasy TO Role_Logistyka;
GRANT SELECT, INSERT, UPDATE ON dokumenty_cmr TO Role_Logistyka;
GRANT SELECT, INSERT, UPDATE ON wymagania_specjalne TO Role_Logistyka;
GRANT SELECT, INSERT, UPDATE ON reklamacje_kontraktowe TO Role_Logistyka;

GRANT SELECT, INSERT, UPDATE ON kontrahenci TO Role_Logistyka;
GRANT SELECT, INSERT, UPDATE ON osoby_kontraktowe TO Role_Logistyka;
GRANT SELECT, INSERT, UPDATE ON lokalizacja_transportowa TO Role_Logistyka;


GRANT SELECT, INSERT, UPDATE ON sklad_ludzki TO Role_Logistyka;
GRANT SELECT, INSERT, UPDATE ON pojazdy_skladu TO Role_Logistyka;
GRANT SELECT, INSERT, UPDATE ON zdjecie_zaladunku TO Role_Logistyka;
GRANT SELECT, INSERT, UPDATE ON zdarzenia_drogowe TO Role_Logistyka;


GRANT SELECT ON status_zlecenia TO Role_Logistyka;
GRANT SELECT ON jednostki_logistyczne TO Role_Logistyka;
GRANT SELECT ON sklad_sprzetu TO Role_Logistyka;
GRANT SELECT ON typ_operacji TO Role_Logistyka;


GRANT SELECT ON Pracownik TO Role_Logistyka;
GRANT SELECT ON Pojazd TO Role_Logistyka;

DENY SELECT ON Wynagrodzenie TO Role_Logistyka;
DENY SELECT ON Umowa TO Role_Logistyka;

GRANT SELECT ON zlecenie_spedycyjne TO Role_Kierowca;
GRANT SELECT ON szczegoly_spedycyjne TO Role_Kierowca;
GRANT SELECT ON ladunki TO Role_Kierowca;
GRANT SELECT ON etapy_trasy TO Role_Kierowca;
GRANT SELECT ON lokalizacja_transportowa TO Role_Kierowca;
GRANT SELECT ON dokumenty_cmr TO Role_Kierowca;

GRANT INSERT, SELECT ON zdarzenia_drogowe TO Role_Kierowca;
GRANT INSERT, SELECT ON zdjecie_zaladunku TO Role_Kierowca;

-- Kierowca może tylko "odklikać" czas startu i końca
GRANT UPDATE (et_czas_rozpoczecia, et_czas_zakonczenia) ON etapy_trasy TO Role_Kierowca;
GRANT UPDATE (ssp_rzeczywista_data_startu, ssp_rzeczywista_data_konca) ON szczegoly_spedycyjne TO Role_Kierowca;


CREATE LOGIN [MarekSpedytor] WITH PASSWORD = 'User_Logist_2026!';
CREATE USER [MarekSpedytor] FOR LOGIN [MarekSpedytor];
ALTER ROLE Role_Logistyka ADD MEMBER [MarekSpedytor];

CREATE LOGIN [JanKierowca] WITH PASSWORD = 'Driver_Safe_123!';
CREATE USER [JanKierowca] FOR LOGIN [JanKierowca];
ALTER ROLE Role_Kierowca ADD MEMBER [JanKierowca];
GO