# Database Setup

The project uses a local SQL Server (MSSQL) database.

## Database Name

```sql
austin_airbnb_dw
```

## Schemas

```sql
raw
clean
analytics
```

## Layer Meaning

- `raw` stores imported CSV data.
- `clean` stores typed and cleaned tables.
- `analytics` stores views used in Power BI.

## Setup Script

Run:

```text
sql/01_create_database_and_schemas.sql
```

After that, run:

```text
sql/02_create_raw_tables.sql
```

Then import the CSV files into the raw tables with DBeaver. DBeaver was used only for this import step. The rest of the SQL work was done in SQL Server.
