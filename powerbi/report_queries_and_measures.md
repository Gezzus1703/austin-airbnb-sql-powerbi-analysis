# Power BI Report Queries and Measures

This file contains the main fields and measures used in the Power BI report.

Most of the data preparation was done earlier in SQL Server (MSSQL). In Power BI I connected to the database and loaded the reporting views from the `analytics` schema.

## Loaded SQL Views

The report was built mainly from these views:

```text
analytics.vw_listing_performance
analytics.vw_map_by_zip_code
analytics.vw_calendar_monthly
analytics.vw_review_monthly
analytics.vw_room_type_summary
analytics.vw_neighbourhood_summary
analytics.vw_overview_metrics
```

The most important view is:

```text
analytics.vw_listing_performance
```

I used it for most cards, slicers and charts because it has listing level data with price, room type, ZIP code, review score and availability.

## Slicers

The same slicers are used on the main report pages:

```text
room_type
zip_code
superhost_status
```

On the availability page I also used:

```text
calendar_month
```

## DAX Measures Used in the Report

I only listed the measures that were used in the final Power BI pages. Some visuals, especially the map, use fields directly from SQL views instead of separate DAX measures.

| Measure | Where it was used |
| --- | --- |
| `Total Listings` | Market Overview |
| `Listings With Price` | Market Overview |
| `Avg Price` | Market Overview, Pricing & Reviews |
| `Avg Review Score` | Market Overview, Pricing & Reviews |
| `Total Reviews` | Pricing & Reviews |
| `Avg Available Days` | Pricing & Reviews, Availability & Revenue |
| `Available Days` | Availability & Revenue |
| `Unavailable Days` | Availability & Revenue |
| `Estimated Revenue` | Availability & Revenue |
| `Available Nights` | Availability & Revenue |
| `Unavailable Nights` | Availability & Revenue |
| `Estimated Revenue Monthly` | Availability & Revenue |

```DAX
Total Listings =
DISTINCTCOUNT('analytics vw_listing_performance'[listing_id])
```

```DAX
Listings With Price =
CALCULATE(
    DISTINCTCOUNT('analytics vw_listing_performance'[listing_id]),
    NOT ISBLANK('analytics vw_listing_performance'[price])
)
```

```DAX
Avg Price =
AVERAGE('analytics vw_listing_performance'[price])
```

```DAX
Avg Review Score =
AVERAGE('analytics vw_listing_performance'[review_scores_rating])
```

```DAX
Total Reviews =
SUM('analytics vw_listing_performance'[number_of_reviews])
```

```DAX
Avg Available Days =
AVERAGE('analytics vw_listing_performance'[availability_365])
```

```DAX
Available Days =
SUM('analytics vw_listing_performance'[available_days])
```

```DAX
Unavailable Days =
SUM('analytics vw_listing_performance'[unavailable_days])
```

```DAX
Estimated Revenue =
SUM('analytics vw_listing_performance'[estimated_revenue_from_unavailable_days])
```

```DAX
Available Nights =
SUM('analytics vw_calendar_monthly'[available_nights])
```

```DAX
Unavailable Nights =
SUM('analytics vw_calendar_monthly'[unavailable_nights])
```

```DAX
Estimated Revenue Monthly =
SUM('analytics vw_calendar_monthly'[estimated_revenue_from_unavailable_nights])
```

## Report Pages

### Market Overview

This page shows the basic market size and pricing overview.

Main visuals:

- total listings card
- listings with price card
- average price card
- average review score card
- listings by room type
- average price by room type
- total listings by ZIP code
- top ZIP codes by average price

### Map & Availability

This page shows listing locations on the Austin map.

Main fields:

```text
zip_location
latitude
longitude
zip_code
room_type
superhost_status
```

The map uses ZIP/location fields prepared in SQL. The map is mainly used to check where listings are concentrated.

### Pricing & Reviews

This page compares price and review metrics.

Main visuals:

- average price by room type
- average review score by room type
- top ZIP codes by average price
- top ZIP codes by total reviews

### Availability & Revenue

This page focuses on availability and estimated revenue.

Main visuals:

- available days card
- unavailable days card
- average available days card
- estimated revenue card
- average available days by room type
- estimated revenue by room type
- available vs unavailable nights by month
- estimated revenue from unavailable nights by month

## Note About Estimated Revenue

Estimated revenue is not exact Airbnb revenue. It is calculated from unavailable nights and listing/calendar prices, so I treat it as an estimate for analysis purposes.
