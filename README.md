# Austin Airbnb SQL & Power BI Analysis

This project analyzes public Inside Airbnb data for Austin, Texas. The goal was to build a full analytics workflow from raw CSV files to SQL cleaning and an interactive Power BI report.

The project is built without Python. DBeaver was used only for a quick CSV import into the database. The main work, including cleaning, data quality checks and reporting views, was done in SQL Server (MSSQL), and the final dashboard was built in Power BI.

## Project Status

Completed.

## Tools

- SQL Server
- DBeaver
- SQL
- Power BI
- Power Query
- GitHub

## Data Source

Source: [Inside Airbnb](https://insideairbnb.com/get-the-data/)

Dataset used:

- city: Austin, Texas, United States
- files: `listings.csv`, `calendar.csv`, `reviews.csv`, `neighbourhoods.csv`
- local raw files are stored in `data/raw`

Raw CSV files are not committed to GitHub because they are large.

## Database Layers

- `raw` - source CSV files imported without business transformations
- `clean` - typed and cleaned tables used for analysis
- `analytics` - views prepared for Power BI

## Main Analysis Areas

- listing supply by room type and neighbourhood
- average price and availability
- review activity over time
- host and listing concentration
- estimated revenue from unavailable nights
- data quality checks before reporting

## Workflow

1. Download Austin CSV files from Inside Airbnb.
2. Unzip files if they are downloaded as `.csv.gz`.
3. Create a local SQL Server database.
4. Create `raw`, `clean` and `analytics` schemas.
5. Import CSV files into `raw` tables using DBeaver.
6. Continue the project in SQL Server (MSSQL).
7. Run row count and import checks.
8. Create cleaned SQL tables.
9. Run data quality checks.
10. Create reporting views.
11. Connect Power BI to the `analytics` views.
12. Build report pages and add screenshots.

## Power BI Report Pages

The report contains four pages:

1. Market Overview
2. Map & Availability
3. Pricing & Reviews
4. Availability & Revenue

The main Power BI measures and report fields are documented here:

[Power BI report queries and measures](powerbi/report_queries_and_measures.md)

## Screenshots

### Market Overview

![Market Overview](powerbi/screenshots/market_overview.png)

### Map & Availability

![Map & Availability](powerbi/screenshots/map_availability.png)

### Pricing & Reviews

![Pricing & Reviews](powerbi/screenshots/pricing_reviews.png)

### Availability & Revenue

![Availability & Revenue](powerbi/screenshots/availability_revenue.png)

## Folder Structure

```text
data/
  raw/
docs/
powerbi/
  report_queries_and_measures.md
  screenshots/
sql/
```

## Current Notes

The Austin dataset is used because it contains usable listing prices, calendar prices and location fields. Estimated revenue is based on unavailable nights and calendar/listing prices, so it should be treated as an estimate rather than exact Airbnb revenue.
