-- Raw tables used for quick CSV import from DBeaver
-- I keep most columns as text here and convert data types in the clean layer.

USE austin_airbnb_dw;
GO

-- Dropping tables makes it easier to run the script again if I need to reload data.
DROP TABLE IF EXISTS raw.reviews;
DROP TABLE IF EXISTS raw.calendar;
DROP TABLE IF EXISTS raw.listings;
DROP TABLE IF EXISTS raw.neighbourhoods;
GO

CREATE TABLE raw.neighbourhoods (
    neighbourhood_group NVARCHAR(255) NULL,
    neighbourhood NVARCHAR(255) NULL
);
GO

-- Calendar file has one row per listing and day.
CREATE TABLE raw.calendar (
    listing_id NVARCHAR(50) NULL,
    [date] NVARCHAR(50) NULL,
    available NVARCHAR(10) NULL,
    price NVARCHAR(50) NULL,
    adjusted_price NVARCHAR(50) NULL,
    minimum_nights NVARCHAR(50) NULL,
    maximum_nights NVARCHAR(50) NULL
);
GO

CREATE TABLE raw.reviews (
    listing_id NVARCHAR(50) NULL,
    id NVARCHAR(50) NULL,
    [date] NVARCHAR(50) NULL,
    reviewer_id NVARCHAR(50) NULL,
    reviewer_name NVARCHAR(255) NULL,
    comments NVARCHAR(MAX) NULL
);
GO

-- Listings has many columns in the source file, so this table is intentionally wide.
CREATE TABLE raw.listings (
    id NVARCHAR(50) NULL,
    listing_url NVARCHAR(500) NULL,
    scrape_id NVARCHAR(50) NULL,
    last_scraped NVARCHAR(50) NULL,
    [source] NVARCHAR(100) NULL,
    name NVARCHAR(MAX) NULL,
    description NVARCHAR(MAX) NULL,
    neighborhood_overview NVARCHAR(MAX) NULL,
    picture_url NVARCHAR(500) NULL,
    host_id NVARCHAR(50) NULL,
    host_url NVARCHAR(500) NULL,
    host_name NVARCHAR(255) NULL,
    host_since NVARCHAR(50) NULL,
    host_location NVARCHAR(500) NULL,
    host_about NVARCHAR(MAX) NULL,
    host_response_time NVARCHAR(100) NULL,
    host_response_rate NVARCHAR(50) NULL,
    host_acceptance_rate NVARCHAR(50) NULL,
    host_is_superhost NVARCHAR(10) NULL,
    host_thumbnail_url NVARCHAR(500) NULL,
    host_picture_url NVARCHAR(500) NULL,
    host_neighbourhood NVARCHAR(255) NULL,
    host_listings_count NVARCHAR(50) NULL,
    host_total_listings_count NVARCHAR(50) NULL,
    host_verifications NVARCHAR(MAX) NULL,
    host_has_profile_pic NVARCHAR(10) NULL,
    host_identity_verified NVARCHAR(10) NULL,
    neighbourhood NVARCHAR(MAX) NULL,
    neighbourhood_cleansed NVARCHAR(255) NULL,
    neighbourhood_group_cleansed NVARCHAR(255) NULL,
    latitude NVARCHAR(50) NULL,
    longitude NVARCHAR(50) NULL,
    property_type NVARCHAR(255) NULL,
    room_type NVARCHAR(100) NULL,
    accommodates NVARCHAR(50) NULL,
    bathrooms NVARCHAR(50) NULL,
    bathrooms_text NVARCHAR(100) NULL,
    bedrooms NVARCHAR(50) NULL,
    beds NVARCHAR(50) NULL,
    amenities NVARCHAR(MAX) NULL,
    price NVARCHAR(50) NULL,
    minimum_nights NVARCHAR(50) NULL,
    maximum_nights NVARCHAR(50) NULL,
    minimum_minimum_nights NVARCHAR(50) NULL,
    maximum_minimum_nights NVARCHAR(50) NULL,
    minimum_maximum_nights NVARCHAR(50) NULL,
    maximum_maximum_nights NVARCHAR(50) NULL,
    minimum_nights_avg_ntm NVARCHAR(50) NULL,
    maximum_nights_avg_ntm NVARCHAR(50) NULL,
    calendar_updated NVARCHAR(50) NULL,
    has_availability NVARCHAR(10) NULL,
    availability_30 NVARCHAR(50) NULL,
    availability_60 NVARCHAR(50) NULL,
    availability_90 NVARCHAR(50) NULL,
    availability_365 NVARCHAR(50) NULL,
    calendar_last_scraped NVARCHAR(50) NULL,
    number_of_reviews NVARCHAR(50) NULL,
    number_of_reviews_ltm NVARCHAR(50) NULL,
    number_of_reviews_l30d NVARCHAR(50) NULL,
    first_review NVARCHAR(50) NULL,
    last_review NVARCHAR(50) NULL,
    review_scores_rating NVARCHAR(50) NULL,
    review_scores_accuracy NVARCHAR(50) NULL,
    review_scores_cleanliness NVARCHAR(50) NULL,
    review_scores_checkin NVARCHAR(50) NULL,
    review_scores_communication NVARCHAR(50) NULL,
    review_scores_location NVARCHAR(50) NULL,
    review_scores_value NVARCHAR(50) NULL,
    license NVARCHAR(255) NULL,
    instant_bookable NVARCHAR(10) NULL,
    calculated_host_listings_count NVARCHAR(50) NULL,
    calculated_host_listings_count_entire_homes NVARCHAR(50) NULL,
    calculated_host_listings_count_private_rooms NVARCHAR(50) NULL,
    calculated_host_listings_count_shared_rooms NVARCHAR(50) NULL,
    reviews_per_month NVARCHAR(50) NULL
);
GO
