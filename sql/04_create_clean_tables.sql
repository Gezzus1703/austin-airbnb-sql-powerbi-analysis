-- Clean tables for the Austin Airbnb data
-- This part changes text columns from raw tables into useful data types.

USE austin_airbnb_dw;
GO

-- Removing old clean tables before creating them again
DROP TABLE IF EXISTS clean.reviews;
DROP TABLE IF EXISTS clean.calendar;
DROP TABLE IF EXISTS clean.listings;
DROP TABLE IF EXISTS clean.neighbourhoods;
GO

-- Neighbourhood list
SELECT DISTINCT
    NULLIF(TRIM(neighbourhood_group), '') AS neighbourhood_group,
    NULLIF(TRIM(neighbourhood), '') AS neighbourhood
INTO clean.neighbourhoods
FROM raw.neighbourhoods;
GO

-- Main listing table
SELECT
    TRY_CONVERT(BIGINT, id) AS listing_id,
    NULLIF(TRIM(name), '') AS listing_name,
    TRY_CONVERT(BIGINT, host_id) AS host_id,
    NULLIF(TRIM(host_name), '') AS host_name,
    TRY_CONVERT(DATE, host_since) AS host_since,
    NULLIF(TRIM(host_response_time), '') AS host_response_time,
    TRY_CONVERT(DECIMAL(5,2), REPLACE(NULLIF(host_response_rate, 'N/A'), '%', '')) AS host_response_rate_pct,
    TRY_CONVERT(DECIMAL(5,2), REPLACE(NULLIF(host_acceptance_rate, 'N/A'), '%', '')) AS host_acceptance_rate_pct,
    CASE LOWER(host_is_superhost)
        WHEN 't' THEN 1
        WHEN 'f' THEN 0
    END AS is_superhost,
    TRY_CONVERT(INT, host_listings_count) AS host_listings_count,
    TRY_CONVERT(INT, host_total_listings_count) AS host_total_listings_count,
    CASE LOWER(host_identity_verified)
        WHEN 't' THEN 1
        WHEN 'f' THEN 0
    END AS is_host_identity_verified,
    NULLIF(TRIM(neighbourhood_cleansed), '') AS neighbourhood,
    NULLIF(TRIM(neighbourhood_group_cleansed), '') AS neighbourhood_group,
    TRY_CONVERT(DECIMAL(10,6), latitude) AS latitude,
    TRY_CONVERT(DECIMAL(10,6), longitude) AS longitude,
    NULLIF(TRIM(property_type), '') AS property_type,
    NULLIF(TRIM(room_type), '') AS room_type,
    TRY_CONVERT(INT, accommodates) AS accommodates,
    TRY_CONVERT(DECIMAL(5,2), bathrooms) AS bathrooms,
    NULLIF(TRIM(bathrooms_text), '') AS bathrooms_text,
    TRY_CONVERT(DECIMAL(5,1), bedrooms) AS bedrooms,
    TRY_CONVERT(DECIMAL(5,1), beds) AS beds,
    TRY_CONVERT(DECIMAL(12,2), NULLIF(REPLACE(REPLACE(price, '$', ''), ',', ''), '')) AS price,
    TRY_CONVERT(INT, minimum_nights) AS minimum_nights,
    TRY_CONVERT(INT, maximum_nights) AS maximum_nights,
    CASE LOWER(has_availability)
        WHEN 't' THEN 1
        WHEN 'f' THEN 0
    END AS has_availability,
    TRY_CONVERT(INT, availability_30) AS availability_30,
    TRY_CONVERT(INT, availability_60) AS availability_60,
    TRY_CONVERT(INT, availability_90) AS availability_90,
    TRY_CONVERT(INT, availability_365) AS availability_365,
    TRY_CONVERT(DATE, calendar_last_scraped) AS calendar_last_scraped,
    TRY_CONVERT(INT, number_of_reviews) AS number_of_reviews,
    TRY_CONVERT(INT, number_of_reviews_ltm) AS number_of_reviews_ltm,
    TRY_CONVERT(INT, number_of_reviews_l30d) AS number_of_reviews_l30d,
    TRY_CONVERT(DATE, first_review) AS first_review,
    TRY_CONVERT(DATE, last_review) AS last_review,
    TRY_CONVERT(DECIMAL(4,2), review_scores_rating) AS review_scores_rating,
    TRY_CONVERT(DECIMAL(4,2), review_scores_accuracy) AS review_scores_accuracy,
    TRY_CONVERT(DECIMAL(4,2), review_scores_cleanliness) AS review_scores_cleanliness,
    TRY_CONVERT(DECIMAL(4,2), review_scores_checkin) AS review_scores_checkin,
    TRY_CONVERT(DECIMAL(4,2), review_scores_communication) AS review_scores_communication,
    TRY_CONVERT(DECIMAL(4,2), review_scores_location) AS review_scores_location,
    TRY_CONVERT(DECIMAL(4,2), review_scores_value) AS review_scores_value,
    NULLIF(TRIM(license), '') AS license,
    CASE LOWER(instant_bookable)
        WHEN 't' THEN 1
        WHEN 'f' THEN 0
    END AS is_instant_bookable,
    TRY_CONVERT(INT, calculated_host_listings_count) AS calculated_host_listings_count,
    TRY_CONVERT(INT, calculated_host_listings_count_entire_homes) AS calculated_host_listings_count_entire_homes,
    TRY_CONVERT(INT, calculated_host_listings_count_private_rooms) AS calculated_host_listings_count_private_rooms,
    TRY_CONVERT(INT, calculated_host_listings_count_shared_rooms) AS calculated_host_listings_count_shared_rooms,
    TRY_CONVERT(DECIMAL(10,2), reviews_per_month) AS reviews_per_month
INTO clean.listings
FROM raw.listings
WHERE TRY_CONVERT(BIGINT, id) IS NOT NULL;
GO

-- Calendar table with prices and availability by date
SELECT
    TRY_CONVERT(BIGINT, listing_id) AS listing_id,
    TRY_CONVERT(DATE, [date]) AS calendar_date,
    CASE LOWER(available)
        WHEN 't' THEN 1
        WHEN 'f' THEN 0
    END AS is_available,
    TRY_CONVERT(DECIMAL(12,2), NULLIF(REPLACE(REPLACE(price, '$', ''), ',', ''), '')) AS price,
    TRY_CONVERT(DECIMAL(12,2), NULLIF(REPLACE(REPLACE(adjusted_price, '$', ''), ',', ''), '')) AS adjusted_price,
    TRY_CONVERT(INT, minimum_nights) AS minimum_nights,
    TRY_CONVERT(INT, maximum_nights) AS maximum_nights
INTO clean.calendar
FROM raw.calendar
WHERE TRY_CONVERT(BIGINT, listing_id) IS NOT NULL
  AND TRY_CONVERT(DATE, [date]) IS NOT NULL;
GO

-- Reviews table, only columns needed for this analysis
SELECT
    TRY_CONVERT(BIGINT, listing_id) AS listing_id,
    TRY_CONVERT(BIGINT, id) AS review_id,
    TRY_CONVERT(DATE, [date]) AS review_date,
    TRY_CONVERT(BIGINT, reviewer_id) AS reviewer_id
INTO clean.reviews
FROM raw.reviews
WHERE TRY_CONVERT(BIGINT, listing_id) IS NOT NULL
  AND TRY_CONVERT(BIGINT, id) IS NOT NULL
  AND TRY_CONVERT(DATE, [date]) IS NOT NULL;
GO

-- Basic indexes, mainly because calendar has a lot of rows
CREATE INDEX IX_clean_listings_listing_id
ON clean.listings (listing_id);
GO

CREATE INDEX IX_clean_calendar_listing_date
ON clean.calendar (listing_id, calendar_date);
GO

CREATE INDEX IX_clean_calendar_date_available
ON clean.calendar (calendar_date, is_available)
INCLUDE (price, adjusted_price);
GO

CREATE INDEX IX_clean_reviews_listing_date
ON clean.reviews (listing_id, review_date);
GO
