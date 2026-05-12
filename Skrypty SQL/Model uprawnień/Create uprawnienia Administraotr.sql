-- ============================================================================
-- SKRYPT ADMINISTRATORA SYSTEMU (PEŁNE UPRAWNIENIA)
-- ============================================================================

-- 1. Tworzenie roli administratora
IF NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = 'Role_Administrator') 
    CREATE ROLE Role_Administrator;
GO

-- 2. Nadanie pełnych uprawnień do wszystkich tabel w schemacie (HR, Flota, Logistyka)
GRANT SELECT, INSERT, UPDATE, DELETE, REFERENCES ON SCHEMA::dbo TO Role_Administrator;
GO

-- 3. Rejestracja głównego konta administratora
IF NOT EXISTS (SELECT * FROM sys.server_principals WHERE name = 'SuperAdmin')
    CREATE LOGIN [SuperAdmin] WITH PASSWORD = 'Admin_Global_2026!';

CREATE USER [SuperAdmin] FOR LOGIN [SuperAdmin];
ALTER ROLE Role_Administrator ADD MEMBER [SuperAdmin];
GO