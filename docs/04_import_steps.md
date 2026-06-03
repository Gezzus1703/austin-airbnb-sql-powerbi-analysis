# Import Steps

The CSV files are imported with DBeaver because it is simple and gives good control over file mapping.

DBeaver was used only for the quick import into the `raw` schema. After the import, the cleaning, checks and reporting views were done in SQL Server (MSSQL).

## Before Import

Run these SQL files first:

```text
sql/01_create_database_and_schemas.sql
sql/02_create_raw_tables.sql
```

## Import Order

Import files into these tables:

| CSV file | Target table |
| --- | --- |
| `neighbourhoods.csv` | `raw.neighbourhoods` |
| `listings.csv` | `raw.listings` |
| `calendar.csv` | `raw.calendar` |
| `reviews.csv` | `raw.reviews` |

## DBeaver Settings

Use these settings during import:

- delimiter: comma
- encoding: UTF-8
- header position: top
- empty strings as NULL: yes
- trim whitespaces: yes
- use transactions: yes

## After Import

Run:

```text
sql/03_raw_row_count_checks.sql
```

Then run:

```text
sql/04_create_clean_tables.sql
sql/05_clean_data_quality_checks.sql
sql/06_create_analytics_views.sql
```

Note: the SQL scripts use `GO` batch separators. If a tool does not support `GO`, run each batch separately.
