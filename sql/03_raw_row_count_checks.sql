-- Quick checks after importing raw CSV files

USE austin_airbnb_dw;
GO

-- Row counts for every raw table
SELECT 'raw.neighbourhoods' AS table_name, COUNT(*) AS row_count FROM raw.neighbourhoods
UNION ALL
SELECT 'raw.listings' AS table_name, COUNT(*) AS row_count FROM raw.listings
UNION ALL
SELECT 'raw.calendar' AS table_name, COUNT(*) AS row_count FROM raw.calendar
UNION ALL
SELECT 'raw.reviews' AS table_name, COUNT(*) AS row_count FROM raw.reviews;
GO

-- Simple preview of imported data
SELECT TOP 10 * FROM raw.listings;
SELECT TOP 10 * FROM raw.calendar;
SELECT TOP 10 * FROM raw.reviews;
SELECT TOP 10 * FROM raw.neighbourhoods;
GO
