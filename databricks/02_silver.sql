USE CATALOG workspace;
USE SCHEMA olist_silver;

CREATE OR REPLACE TABLE orders AS
SELECT
  order_id,
  customer_id,
  order_status,
  CAST(order_purchase_timestamp      AS TIMESTAMP) AS ordered_at,
  CAST(order_approved_at             AS TIMESTAMP) AS approved_at,
  CAST(order_delivered_carrier_date  AS TIMESTAMP) AS shipped_at,
  CAST(order_delivered_customer_date AS TIMESTAMP) AS delivered_at,
  CAST(order_estimated_delivery_date AS DATE)      AS estimated_delivery_date,
  _loaded_at
FROM olist_bronze.orders;

CREATE OR REPLACE TABLE order_items AS
SELECT
  order_id,
  CAST(order_item_id AS INT)            AS order_item_id,
  product_id,
  seller_id,
  CAST(shipping_limit_date AS TIMESTAMP) AS shipping_limit_at,
  CAST(price AS DECIMAL(10,2))          AS price,
  CAST(freight_value AS DECIMAL(10,2))  AS freight_value,
  _loaded_at
FROM olist_bronze.order_items;

CREATE OR REPLACE TABLE payments AS
SELECT
  order_id,
  CAST(payment_sequential AS INT)       AS payment_sequential,
  payment_type,
  CAST(payment_installments AS INT)     AS payment_installments,
  CAST(payment_value AS DECIMAL(10,2))  AS payment_amount,
  _loaded_at
FROM olist_bronze.order_payments;

CREATE OR REPLACE TABLE reviews AS
SELECT
  review_id,
  order_id,
  TRY_CAST(review_score AS INT)             AS review_score,
  review_comment_title                      AS comment_title,
  review_comment_message                    AS comment_message,
  TRY_CAST(review_creation_date AS TIMESTAMP)    AS created_at,
  TRY_CAST(review_answer_timestamp AS TIMESTAMP) AS answered_at,
  _loaded_at
FROM olist_bronze.order_reviews;

CREATE OR REPLACE TABLE customers AS
SELECT
  customer_id,
  customer_unique_id,
  LPAD(CAST(customer_zip_code_prefix AS STRING), 5, '0') AS zip_code_prefix,
  customer_city  AS city,
  customer_state AS state,
  _loaded_at
FROM olist_bronze.customers;

CREATE OR REPLACE TABLE sellers AS
SELECT
  seller_id,
  LPAD(CAST(seller_zip_code_prefix AS STRING), 5, '0') AS zip_code_prefix,
  seller_city  AS city,
  seller_state AS state,
  _loaded_at
FROM olist_bronze.sellers;

CREATE OR REPLACE TABLE products AS
SELECT
  product_id,
  product_category_name                     AS category_name_pt,
  CAST(product_name_lenght AS INT)          AS name_length,
  CAST(product_description_lenght AS INT)   AS description_length,
  CAST(product_photos_qty AS INT)           AS photos_qty,
  CAST(product_weight_g AS INT)             AS weight_g,
  CAST(product_length_cm AS INT)            AS length_cm,
  CAST(product_height_cm AS INT)            AS height_cm,
  CAST(product_width_cm AS INT)             AS width_cm,
  _loaded_at
FROM olist_bronze.products;

-- column list after the alias renames by position -> fixes a hidden BOM in the first header
CREATE OR REPLACE TABLE category_translation AS
SELECT category_name_pt, category_name_en, _loaded_at
FROM olist_bronze.category_translation
  AS t(category_name_pt, category_name_en, _source_file, _loaded_at);