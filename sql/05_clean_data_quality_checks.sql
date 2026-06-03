-- Basic checks after creating clean tables

USE austin_airbnb_dw;
GO

-- Row counts after cleaning
SELECT 'clean.neighbourhoods' AS table_name, COUNT(*) AS row_count FROM clean.neighbourhoods
UNION ALL
SELECT 'clean.listings' AS table_name, COUNT(*) AS row_count FROM clean.listings
UNION ALL
SELECT 'clean.calendar' AS table_name, COUNT(*) AS row_count FROM clean.calendar
UNION ALL
SELECT 'clean.reviews' AS table_name, COUNT(*) AS row_count FROM clean.reviews;
GO

-- Missing values in the most important listing columns
SELECT
    COUNT(*) AS total_listings,
    SUM(CASE WHEN listing_id IS NULL THEN 1 ELSE 0 END) AS null_listing_id,
    SUM(CASE WHEN host_id IS NULL THEN 1 ELSE 0 END) AS null_host_id,
    SUM(CASE WHEN neighbourhood IS NULL THEN 1 ELSE 0 END) AS null_neighbourhood,
    SUM(CASE WHEN room_type IS NULL THEN 1 ELSE 0 END) AS null_room_type,
    SUM(CASE WHEN price IS NULL THEN 1 ELSE 0 END) AS null_price
FROM clean.listings;
GO

-- Missing values in calendar data
SELECT
    COUNT(*) AS total_calendar_rows,
    SUM(CASE WHEN listing_id IS NULL THEN 1 ELSE 0 END) AS null_listing_id,
    SUM(CASE WHEN calendar_date IS NULL THEN 1 ELSE 0 END) AS null_calendar_date,
    SUM(CASE WHEN is_available IS NULL THEN 1 ELSE 0 END) AS null_is_available,
    SUM(CASE WHEN price IS NULL THEN 1 ELSE 0 END) AS null_price
FROM clean.calendar;
GO

-- Missing values in reviews data
SELECT
    COUNT(*) AS total_reviews,
    SUM(CASE WHEN listing_id IS NULL THEN 1 ELSE 0 END) AS null_listing_id,
    SUM(CASE WHEN review_id IS NULL THEN 1 ELSE 0 END) AS null_review_id,
    SUM(CASE WHEN review_date IS NULL THEN 1 ELSE 0 END) AS null_review_date
FROM clean.reviews;
GO

-- Listing id should be unique in clean.listings
SELECT
    listing_id,
    COUNT(*) AS duplicate_count
FROM clean.listings
GROUP BY listing_id
HAVING COUNT(*) > 1;
GO

-- Calendar date range
SELECT
    MIN(calendar_date) AS min_calendar_date,
    MAX(calendar_date) AS max_calendar_date
FROM clean.calendar;
GO

-- Calendar rows without matching listing
SELECT
    COUNT(*) AS calendar_rows_without_listing
FROM clean.calendar c
LEFT JOIN clean.listings l
    ON c.listing_id = l.listing_id
WHERE l.listing_id IS NULL;
GO

-- Small preview of clean listings
SELECT TOP 20
    listing_id,
    listing_name,
    neighbourhood,
    room_type,
    price,
    availability_365,
    review_scores_rating
FROM clean.listings
ORDER BY listing_id;
GO
