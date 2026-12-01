# Olist e-commerce analytics engineering project

End-to-end analytics engineering on ~100k real orders from Olist (Brazilian e-commerce, 2016–2018):
raw CSVs → DuckDB → dbt (staging → marts) → star schema ready for BI.

![Lineage](docs/lineage.png)

## Stack
DuckDB · dbt v2 · Git/GitHub · (next: Power BI, Databricks)

## Data model
| Model | Grain | Purpose |
|---|---|---|
| fct_orders | one row per order | revenue, delivery performance |
| fct_order_items | one row per item | product and seller analysis |
| dim_customers | one row per person | repeat customers, lifetime value |
| dim_products | one row per product | category (English) |
| dim_date | one row per day | calendar for time analysis |

## Modelling choices
- **Staging = one source each, rename and cast only.** Fixed source typos (`lenght`) once.
- **Aggregate before joining.** Items and payments are rolled up to the order before the join, which avoids fan-out.
- **`customer_unique_id`, not `customer_id`.** In Olist, `customer_id` is per order, so the customer dimension uses the person-level ID.
- **Two fact tables.** Products sit at item level, so they can't hang off an order-level fact.

## Data quality
36 checks run with `dbt build`: keys unique and not null, relationships between facts and dimensions,
accepted order statuses, no negative amounts, and payment totals reconciled to the raw source.

## Metrics
- Revenue = sum of payments
- Orders = count of orders
- Average order value = revenue / orders

## Key findings
- (fill in: share of repeat customers from dim_customers)
- (fill in: share of late deliveries from fct_orders)

## How to run
1. Download the Olist dataset from Kaggle into `data/raw/`
2. `duckdb olist.duckdb -c ".read sql/01_load_raw.sql"`
3. Set up a dbt profile pointing to `olist.duckdb` (type: duckdb)
4. `cd olist_dbt && dbt build`