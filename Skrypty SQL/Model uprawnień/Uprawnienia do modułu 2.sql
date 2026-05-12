-- 1. TWORZENIE RÓL
CREATE ROLE Dyrektor_HR;
CREATE ROLE Specjalista_HR;
GO

-- 2. NADAWANIE UPRAWNIEŃ DLA Dyrektor_HR (Pełny dostęp)
GRANT SELECT, INSERT, UPDATE, DELETE ON Pracownik TO Dyrektor_HR;
GRANT SELECT, INSERT, UPDATE, DELETE ON Umowa TO Dyrektor_HR;
GRANT SELECT, INSERT, UPDATE, DELETE ON Wynagrodzenie TO Dyrektor_HR;
GRANT SELECT, INSERT, UPDATE, DELETE ON Premia TO Dyrektor_HR;
GRANT SELECT, INSERT, UPDATE, DELETE ON Kara TO Dyrektor_HR;
GRANT SELECT, INSERT, UPDATE, DELETE ON KontoBankowe TO Dyrektor_HR;
GRANT SELECT, INSERT, UPDATE, DELETE ON HistoriaStanowisk TO Dyrektor_HR;
GRANT SELECT, INSERT, UPDATE, DELETE ON Nieobecnosc TO Dyrektor_HR;
GRANT SELECT, INSERT, UPDATE, DELETE ON Adres TO Dyrektor_HR;
GRANT SELECT, INSERT, UPDATE, DELETE ON BadanieISzkolenie TO Dyrektor_HR;
GRANT SELECT, INSERT, UPDATE, DELETE ON UprawnieniePracownika TO Dyrektor_HR;
GRANT SELECT, INSERT, UPDATE, DELETE ON SkanDokumentu TO Dyrektor_HR;
-- Tabele słownikowe
GRANT SELECT, INSERT, UPDATE ON Dzial TO Dyrektor_HR;
GRANT SELECT, INSERT, UPDATE ON Stanowisko TO Dyrektor_HR;
GRANT SELECT, INSERT, UPDATE ON TypNieobecnosci TO Dyrektor_HR;
GRANT SELECT, INSERT, UPDATE ON RodzajUprawnien TO Dyrektor_HR;
GO

-- 3. NADAWANIE UPRAWNIEŃ DLA Specjalista_HR (Bez finansów i usuwania)
GRANT SELECT, INSERT, UPDATE ON Pracownik TO Specjalista_HR;
GRANT SELECT, INSERT, UPDATE ON Nieobecnosc TO Specjalista_HR;
GRANT SELECT, INSERT, UPDATE ON Adres TO Specjalista_HR;
GRANT SELECT, INSERT, UPDATE ON BadanieISzkolenie TO Specjalista_HR;
GRANT SELECT, INSERT, UPDATE ON UprawnieniePracownika TO Specjalista_HR;
GRANT SELECT, INSERT, UPDATE ON SkanDokumentu TO Specjalista_HR;
GRANT SELECT, INSERT, UPDATE ON HistoriaStanowisk TO Specjalista_HR;
GRANT SELECT ON Dzial TO Specjalista_HR;
GRANT SELECT ON Stanowisko TO Specjalista_HR;
GRANT SELECT ON TypNieobecnosci TO Specjalista_HR;
-- Specjalista nie widzi tabel: Wynagrodzenie, Premia, Kara, Umowa
GO

-- Dyrektor (Jan Kowalski)
CREATE USER JanHR WITHOUT LOGIN; 
ALTER ROLE Dyrektor_HR ADD MEMBER JanHR;

-- Specjalista (Anna Nowak)
CREATE USER AnnaKadry WITHOUT LOGIN;
ALTER ROLE Specjalista_HR ADD MEMBER AnnaKadry;

-- Spedytor z innego modułu (Marek Logistyk)
CREATE USER MarekLogistyk WITHOUT LOGIN;
ALTER ROLE Specjalista_HR ADD MEMBER MarekLogistyk;
GO

