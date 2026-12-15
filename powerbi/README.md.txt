# Olist sales report (Power BI)

Power BI report on the dbt star schema in this repo (`olist_dbt`):
raw CSVs → DuckDB → dbt (tested marts) → Parquet → Power BI.

![Sales overview](screenshots/01_sales_overview.png)

## Model
Star schema from dbt: fct_orders (order grain), fct_order_items (item grain),
dim_customers, dim_products, dim_date. Single-direction, many-to-one relationships;
the two facts share dimensions and are not linked to each other.

## Measures
Revenue, Orders, AOV, Revenue PY, Revenue YoY %, Customers, Item revenue,
Items sold, Active sellers, Late delivery %, Avg delivery days, Repeat customer %.

## Key findings (Jan–Aug 2018)
- Revenue +137% vs Jan–Aug 2017; peak month Nov 2017 (Black Friday)
- Delivery takes ~12 days to DF but 25–28 days to northern states
- Only ~3% of customers order more than once

## Data note
Source data is complete Jan 2017 – Aug 2018, so the report is limited to complete
months and year-over-year compares the same months.

## Migrating Qlik apps to Power BI: what changes
(your paragraph, see below)