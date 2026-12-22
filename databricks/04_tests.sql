USE CATALOG workspace;

SELECT assert_true(
  (SELECT SUM(payment_amount) FROM olist_gold.fct_orders) =
  (SELECT SUM(payment_amount) FROM olist_silver.payments),
  'fct_orders revenue differs from payments – fan-out?');

SELECT assert_true(
  (SELECT COUNT(*) - COUNT(DISTINCT order_id) FROM olist_gold.fct_orders) = 0,
  'duplicate order_id in fct_orders');

SELECT assert_true(
  (SELECT COUNT(*) FROM olist_gold.fct_order_items) =
  (SELECT COUNT(*) FROM olist_silver.order_items),
  'fct_order_items row count differs from silver');

SELECT assert_true(
  (SELECT COUNT(*) FROM olist_gold.fct_orders f
     LEFT ANTI JOIN olist_gold.dim_customers c
     ON f.customer_unique_id = c.customer_unique_id) = 0,
  'orders without a customer in dim_customers');