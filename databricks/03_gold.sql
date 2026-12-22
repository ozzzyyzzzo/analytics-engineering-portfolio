USE CATALOG workspace;
USE SCHEMA olist_gold;

-- fct_orders: one row per order. Aggregate items and payments FIRST (no fan-out)
CREATE OR REPLACE TABLE fct_orders AS
WITH items AS (
  SELECT order_id,
         COUNT(*)           AS items_count,
         SUM(price)         AS items_value,
         SUM(freight_value) AS freight_value
  FROM olist_silver.order_items
  GROUP BY order_id
),
payments AS (
  SELECT order_id, SUM(payment_amount) AS payment_amount
  FROM olist_silver.payments
  GROUP BY order_id
)
SELECT
  o.order_id,
  o.customer_id,
  c.customer_unique_id,
  o.order_status,
  CAST(o.ordered_at AS DATE)                         AS order_date,
  o.ordered_at,
  o.delivered_at,
  o.estimated_delivery_date,
  DATEDIFF(o.delivered_at, o.ordered_at)             AS delivery_days,
  CASE WHEN o.delivered_at IS NULL THEN NULL
       ELSE CAST(o.delivered_at AS DATE) > o.estimated_delivery_date END AS is_late,
  COALESCE(i.items_count, 0)                         AS items_count,
  i.items_value,
  i.freight_value,
  p.payment_amount
FROM olist_silver.orders o
JOIN olist_silver.customers c ON o.customer_id = c.customer_id
LEFT JOIN items i    ON o.order_id = i.order_id
LEFT JOIN payments p ON o.order_id = p.order_id;

-- fct_order_items: one row per order line (for products and sellers)
CREATE OR REPLACE TABLE fct_order_items AS
SELECT
  i.order_id,
  i.order_item_id,
  CAST(o.ordered_at AS DATE)       AS order_date,
  c.customer_unique_id,
  i.product_id,
  i.seller_id,
  i.price,
  i.freight_value,
  i.price + i.freight_value        AS item_total
FROM olist_silver.order_items i
JOIN olist_silver.orders o    ON i.order_id = o.order_id
JOIN olist_silver.customers c ON o.customer_id = c.customer_id;

-- dim_customers: one row per PERSON (customer_unique_id)
CREATE OR REPLACE TABLE dim_customers AS
SELECT
  c.customer_unique_id,
  MAX_BY(c.city,  o.ordered_at)        AS city,
  MAX_BY(c.state, o.ordered_at)        AS state,
  COUNT(DISTINCT o.order_id)           AS orders_count,
  MIN(CAST(o.ordered_at AS DATE))      AS first_order_date,
  MAX(CAST(o.ordered_at AS DATE))      AS last_order_date,
  COUNT(DISTINCT o.order_id) > 1       AS is_repeat_customer
FROM olist_silver.customers c
JOIN olist_silver.orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_unique_id;

-- dim_products: English category, falling back to Portuguese, then 'unknown'
CREATE OR REPLACE TABLE dim_products AS
SELECT
  p.product_id,
  COALESCE(t.category_name_en, p.category_name_pt, 'unknown') AS category_name,
  p.category_name_pt,
  p.weight_g,
  p.photos_qty
FROM olist_silver.products p
LEFT JOIN olist_silver.category_translation t
  ON p.category_name_pt = t.category_name_pt;

-- dim_sellers (new – wasn't in dbt; handy for the seller page)
CREATE OR REPLACE TABLE dim_sellers AS
SELECT seller_id, city, state
FROM olist_silver.sellers;

-- dim_date: calendar with no gaps, 2016–2018
CREATE OR REPLACE TABLE dim_date AS
SELECT
  d                          AS date_day,
  YEAR(d)                    AS year,
  QUARTER(d)                 AS quarter,
  MONTH(d)                   AS month,
  DATE_FORMAT(d, 'MMM')      AS month_name,
  DATE_FORMAT(d, 'yyyy-MM')  AS year_month,
  DAYOFWEEK(d)               AS day_of_week,
  DAYOFWEEK(d) IN (1, 7)     AS is_weekend
FROM (SELECT EXPLODE(SEQUENCE(DATE'2016-01-01', DATE'2018-12-31', INTERVAL 1 DAY)) AS d);