-- Views prepared for the Power BI report

USE austin_airbnb_dw;
GO

-- Main KPI view
CREATE OR ALTER VIEW analytics.vw_overview_metrics AS
SELECT
    COUNT(*) AS total_listings,
    SUM(CASE WHEN price IS NOT NULL THEN 1 ELSE 0 END) AS listings_with_price,
    COUNT(DISTINCT host_id) AS total_hosts,
    AVG(price) AS avg_listing_price,
    AVG(review_scores_rating) AS avg_review_score,
    AVG(CAST(availability_365 AS DECIMAL(10,2))) AS avg_availability_365,
    SUM(number_of_reviews) AS total_listing_reviews
FROM clean.listings;
GO

-- Room type summary for charts
CREATE OR ALTER VIEW analytics.vw_room_type_summary AS
SELECT
    room_type,
    COUNT(*) AS total_listings,
    COUNT(DISTINCT host_id) AS total_hosts,
    AVG(price) AS avg_price,
    AVG(review_scores_rating) AS avg_review_score,
    AVG(CAST(availability_365 AS DECIMAL(10,2))) AS avg_availability_365,
    SUM(number_of_reviews) AS total_reviews
FROM clean.listings
GROUP BY room_type;
GO

-- ZIP code summary for charts
CREATE OR ALTER VIEW analytics.vw_neighbourhood_summary AS
SELECT
    neighbourhood,
    COUNT(*) AS total_listings,
    COUNT(DISTINCT host_id) AS total_hosts,
    AVG(price) AS avg_price,
    AVG(review_scores_rating) AS avg_review_score,
    AVG(CAST(availability_365 AS DECIMAL(10,2))) AS avg_availability_365,
    SUM(number_of_reviews) AS total_reviews
FROM clean.listings
GROUP BY neighbourhood;
GO

-- Monthly calendar summary
CREATE OR ALTER VIEW analytics.vw_calendar_monthly AS
SELECT
    DATEFROMPARTS(YEAR(calendar_date), MONTH(calendar_date), 1) AS calendar_month,
    COUNT(*) AS calendar_rows,
    SUM(CASE WHEN is_available = 1 THEN 1 ELSE 0 END) AS available_nights,
    SUM(CASE WHEN is_available = 0 THEN 1 ELSE 0 END) AS unavailable_nights,
    AVG(price) AS avg_calendar_price,
    SUM(CASE WHEN is_available = 0 THEN price ELSE 0 END) AS estimated_revenue_from_unavailable_nights
FROM clean.calendar
GROUP BY DATEFROMPARTS(YEAR(calendar_date), MONTH(calendar_date), 1);
GO

-- Monthly review summary
CREATE OR ALTER VIEW analytics.vw_review_monthly AS
SELECT
    DATEFROMPARTS(YEAR(review_date), MONTH(review_date), 1) AS review_month,
    COUNT(*) AS total_reviews
FROM clean.reviews
GROUP BY DATEFROMPARTS(YEAR(review_date), MONTH(review_date), 1);
GO

-- Listing level view used for most visuals and measures
CREATE OR ALTER VIEW analytics.vw_listing_performance AS
SELECT
    l.listing_id,
    l.listing_name,
    l.host_id,
    l.host_name,
    l.neighbourhood,
    l.neighbourhood AS zip_code,
    CONCAT(l.neighbourhood, ', Austin, TX, USA') AS zip_location,
    l.latitude,
    l.longitude,
    l.property_type,
    l.room_type,
    l.accommodates,
    l.price,
    l.availability_365,
    l.number_of_reviews,
    l.review_scores_rating,
    l.is_superhost,
    CASE
        WHEN l.is_superhost = 1 THEN 'Superhost'
        WHEN l.is_superhost = 0 THEN 'Not superhost'
        ELSE 'Unknown'
    END AS superhost_status,
    l.is_instant_bookable,
    COUNT(c.calendar_date) AS calendar_days,
    SUM(CASE WHEN c.is_available = 1 THEN 1 ELSE 0 END) AS available_days,
    SUM(CASE WHEN c.is_available = 0 THEN 1 ELSE 0 END) AS unavailable_days,
    AVG(c.price) AS avg_calendar_price,
    SUM(CASE WHEN c.is_available = 0 THEN c.price ELSE 0 END) AS estimated_revenue_from_unavailable_days
FROM clean.listings l
LEFT JOIN clean.calendar c
    ON l.listing_id = c.listing_id
GROUP BY
    l.listing_id,
    l.listing_name,
    l.host_id,
    l.host_name,
    l.neighbourhood,
    l.latitude,
    l.longitude,
    l.property_type,
    l.room_type,
    l.accommodates,
    l.price,
    l.availability_365,
    l.number_of_reviews,
    l.review_scores_rating,
    l.is_superhost,
    l.is_instant_bookable;
GO

-- Map view grouped by ZIP, room type and superhost status
CREATE OR ALTER VIEW analytics.vw_map_by_zip_code AS
SELECT
    neighbourhood AS zip_code,
    CONCAT(neighbourhood, ', Austin, TX, USA') AS zip_location,
    room_type,
    CASE
        WHEN is_superhost = 1 THEN 'Superhost'
        WHEN is_superhost = 0 THEN 'Not superhost'
        ELSE 'Unknown'
    END AS superhost_status,
    CAST(AVG(CAST(latitude AS DECIMAL(18,6))) AS DECIMAL(10,6)) AS latitude,
    CAST(AVG(CAST(longitude AS DECIMAL(18,6))) AS DECIMAL(10,6)) AS longitude,
    COUNT(*) AS total_listings,
    AVG(price) AS avg_price,
    AVG(review_scores_rating) AS avg_review_score,
    AVG(CAST(availability_365 AS DECIMAL(10,2))) AS avg_availability_365,
    SUM(number_of_reviews) AS total_reviews
FROM clean.listings
WHERE neighbourhood IS NOT NULL
  AND latitude IS NOT NULL
  AND longitude IS NOT NULL
  AND latitude BETWEEN 29 AND 31
  AND longitude BETWEEN -99 AND -96
GROUP BY
    neighbourhood,
    room_type,
    CASE
        WHEN is_superhost = 1 THEN 'Superhost'
        WHEN is_superhost = 0 THEN 'Not superhost'
        ELSE 'Unknown'
    END;
GO
