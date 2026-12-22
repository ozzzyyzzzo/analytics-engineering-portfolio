USE CATALOG workspace;

-- 1. Row counts
SELECT 'fct_orders' t, COUNT(*) n FROM olist_gold.fct_orders UNION ALL
SELECT 'fct_order_items', COUNT(*) FROM olist_gold.fct_order_items UNION ALL
SELECT 'dim_customers', COUNT(*) FROM olist_gold.dim_customers UNION ALL
SELECT 'dim_products', COUNT(*) FROM olist_gold.dim_products UNION ALL
SELECT 'dim_date', COUNT(*) FROM olist_gold.dim_date;

-- 2. No fan-out
SELECT (SELECT SUM(payment_amount) FROM olist_gold.fct_orders)   AS gold_revenue,
       (SELECT SUM(payment_amount) FROM olist_silver.payments)   AS silver_revenue;

-- 3. 
SELECT SUM(payment_amount)                         AS revenue,        -- ≈ 8.69M
       COUNT(*)                                    AS orders,         -- ≈ 54K
       COUNT(DISTINCT customer_unique_id)          AS customers,      -- ≈ 53K
       ROUND(100 * AVG(CASE WHEN order_status = 'delivered'
                            THEN CAST(is_late AS INT) END), 1) AS late_pct  -- ≈ 9.4
FROM olist_gold.fct_orders
WHERE order_date BETWEEN '2018-01-01' AND '2018-08-31';

-- 4. Products without a category name 
SELECT COUNT(*) FROM olist_gold.dim_products WHERE category_name = 'unknown';