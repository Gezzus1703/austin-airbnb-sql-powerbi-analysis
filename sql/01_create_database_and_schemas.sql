-- Database and schemas for the Austin Airbnb project

IF DB_ID('austin_airbnb_dw') IS NULL
BEGIN
    CREATE DATABASE austin_airbnb_dw;
END;
GO

USE austin_airbnb_dw;
GO

-- raw = imported CSV data
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'raw')
BEGIN
    EXEC('CREATE SCHEMA raw');
END;
GO

-- clean = typed and cleaned tables
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'clean')
BEGIN
    EXEC('CREATE SCHEMA clean');
END;
GO

-- analytics = views used later in Power BI
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'analytics')
BEGIN
    EXEC('CREATE SCHEMA analytics');
END;
GO
