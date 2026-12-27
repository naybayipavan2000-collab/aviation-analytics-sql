# Aviation Analytics | Flight Operations & Passenger Insights

![MySQL 8.0](https://img.shields.io/badge/MySQL-8.0-4479A1?logo=mysql&logoColor=white)
![SQL Analytics](https://img.shields.io/badge/SQL-Data%20Analytics-176B87)

## Overview

A practical MySQL portfolio project analyzing flight operations, ticket sales, route pricing, and passenger loyalty. The project models five related aviation entities and answers eight business questions using SQL joins, aggregations, common table expressions (CTEs), and window functions.

## Business questions

| # | Analysis | SQL technique |
|---|---|---|
| 1 | Which airport has the most departures? | GROUP BY, COUNT, DENSE_RANK |
| 2 | Which airline sold the most tickets? | LEFT JOIN, COUNT |
| 3 | What routes does IndiGo operate? | Multiple INNER JOINs, aliases |
| 4 | Which airline leads departures at each airport? | CTE, DENSE_RANK, partitioning |
| 5 | How long are scheduled flights? | TIMESTAMPDIFF, CASE |
| 6 | What is each passenger's booking history? | MIN, MAX, COUNT DISTINCT |
| 7 | What tickets have the highest price per directed route? | CTE, RANK |
| 8 | Who are the top spenders in each loyalty tier? | SUM, CTE, RANK |

## Dataset

The supplied sample covers August 1–16, 2025 and contains 105 rows across five relational tables.

| Table | Rows | Grain |
|---|---:|---|
| Airports | 5 | One row per airport |
| Airlines | 5 | One row per airline |
| Flights | 16 | One row per scheduled flight |
| Passengers | 25 | One row per passenger identifier |
| Tickets | 54 | One row per ticket |

Passenger names have been replaced with identifiers and dates of birth omitted. The sample is for demonstration, not an authoritative flight or financial feed. Prices do not specify a currency.

## Data model

```mermaid
erDiagram
    AIRPORTS ||--o{ FLIGHTS : originates
    AIRPORTS ||--o{ FLIGHTS : receives
    AIRLINES ||--o{ FLIGHTS : operates
    FLIGHTS ||--o{ TICKETS : has
    PASSENGERS ||--o{ TICKETS : books
```

See [data dictionary](docs/DATA_DICTIONARY.md) for keys, column definitions, and grains.

## Key findings

| Metric | Sample result |
|---|---:|
| Scheduled flights | 16 |
| Tickets | 54 |
| Total ticket value (unspecified units) | 352,600 |
| Busiest airport | Delhi: 4 departures |
| Leading airline by ticket count | Delta Airlines: 16 (29.6%) |
| Highest individual ticket price | 10,400 |
| Duration groups (short / medium / long) | 1 / 4 / 11 |
| Flight records without tickets | 6 |

- At Mumbai, Air India, Delta Airlines, and IndiGo tie at one departure each. The ranking query preserves all tied leaders.
- Two Gold-status passengers tie at 17,600 total ticket value. The loyalty analysis preserves that tie.
- Five passenger-flight pairs contain multiple ticket records. Ticket counts and unique flight counts therefore use different measures.

Full [analysis notes](docs/ANALYSIS_REPORT.md) and [expected output CSVs](results/) are included.

## Run locally in MySQL Workbench

1. Connect to a MySQL 8.0 server. No credentials are included.
2. Open and execute `sql/01_create_database.sql` **once**, using a new, empty database named `aviation_analytics_demo`. This intentionally does not drop any existing database. If the name already exists, use a different name consistently in all four scripts or use an empty database you control.
3. Run `sql/02_insert_sample_data.sql` once.
4. Run the statements in `sql/03_aviation_analysis.sql` one at a time or execute the entire script.
5. Run `sql/04_data_quality_checks.sql` to reconcile row counts, ticket values, duplicate passenger-flight pairs and missing ticket records.

Alternatively, run `aviation_analytics.sql` once on a clean server for the combined flow. Do not run both setup methods on the same populated database.

## Project structure

```text
aviation-analytics-sql/
├── README.md
├── aviation_analytics.sql
├── sql/
│   ├── 01_create_database.sql
│   ├── 02_insert_sample_data.sql
│   ├── 03_aviation_analysis.sql
│   └── 04_data_quality_checks.sql
├── docs/
│   ├── ANALYSIS_REPORT.md
│   ├── DATA_DICTIONARY.md
│   ├── GITHUB_UPLOAD_GUIDE.md
│   └── VALIDATION.md
└── results/
    └── query output CSVs
```

## SQL skills demonstrated

Relational schema design, primary and foreign keys, DDL, DML, INNER and LEFT JOINs, aliases, aggregation, date functions, conditional logic, common table expressions, window functions, tie handling, and data quality checks.

## Scope and next steps

This project demonstrates reproducible SQL analytics on a small sample, not live aircraft tracking. The timestamps lack time-zone offsets; durations are arithmetic differences rather than validated airborne flight times. Ticket records are not modeled as completed travel or realized revenue. Extend this model with public flight data, documented time zones, validated transaction grain, indexes based on measured workloads, and a Power BI dashboard.

## Author

Pavan Naybayi | Associate Analyst  
SQL • Power BI • Excel • Data Analytics
