CREATE ROLE fleet_admin;
CREATE ROLE fleet_operator;
CREATE ROLE fleet_mechanic;
GO

GRANT SELECT, INSERT, UPDATE, DELETE ON Status_zasobow TO fleet_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON Typ_Naczepy TO fleet_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON Firmy_Ubezpieczeniowe TO fleet_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON Czesci_Eksploatacyjne TO fleet_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON Magazyn_Czesci_Wlasny TO fleet_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON Marki_Pojazdów TO fleet_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON Modele_Pojazdow TO fleet_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON Pojazd TO fleet_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON Ubezpieczenia_Polisy TO fleet_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON Historia_Serwisowa TO fleet_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON Dokumenty_Pojazdu TO fleet_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON Karty_paliwowe TO fleet_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON Wyposazenie_Pojazdow TO fleet_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON Rejestr_Wypożyczeń_Sprzętu TO fleet_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON Przeglądy_Pojazdów TO fleet_admin;
GO

GRANT SELECT ON Pojazd TO fleet_operator;
GRANT UPDATE (po_fk_id_status) ON Pojazd TO fleet_operator;
GRANT SELECT ON Dokumenty_Pojazdu TO fleet_operator;
GRANT SELECT ON Przeglądy_Pojazdów TO fleet_operator;
GRANT SELECT, INSERT, UPDATE ON Karty_paliwowe TO fleet_operator;
GRANT SELECT, INSERT, UPDATE ON Wyposazenie_Pojazdow TO fleet_operator;
GRANT SELECT, INSERT, UPDATE ON Rejestr_Wypożyczeń_Sprzętu TO fleet_operator;
GO

GRANT SELECT ON Pojazd TO fleet_mechanic;
GRANT SELECT, INSERT, UPDATE ON Historia_Serwisowa TO fleet_mechanic;
GRANT SELECT, INSERT, UPDATE ON Czesci_Eksploatacyjne TO fleet_mechanic;
GRANT SELECT, UPDATE ON Magazyn_Czesci_Wlasny TO fleet_mechanic;
GRANT SELECT ON Przeglądy_Pojazdów TO fleet_mechanic;
GO

IF NOT EXISTS (SELECT * FROM sys.server_principals WHERE name = 'admin_floty_login')
BEGIN
    CREATE LOGIN admin_floty_login WITH PASSWORD = 'AdminStrongPass!2026';
END
CREATE USER uzytkownik_admin FOR LOGIN admin_floty_login;
ALTER ROLE fleet_admin ADD MEMBER uzytkownik_admin;

IF NOT EXISTS (SELECT * FROM sys.server_principals WHERE name = 'operator_floty_login')
BEGIN
    CREATE LOGIN operator_floty_login WITH PASSWORD = 'OperatorPass_123';
END
CREATE USER uzytkownik_operator FOR LOGIN operator_floty_login;
ALTER ROLE fleet_operator ADD MEMBER uzytkownik_operator;

IF NOT EXISTS (SELECT * FROM sys.server_principals WHERE name = 'mechanik_floty_login')
BEGIN
    CREATE LOGIN mechanik_floty_login WITH PASSWORD = 'WorkshopSecurePass!';
END
CREATE USER uzytkownik_mechanik FOR LOGIN mechanik_floty_login;
ALTER ROLE fleet_mechanic ADD MEMBER uzytkownik_mechanik;
GO