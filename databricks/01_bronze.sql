USE CATALOG workspace;
USE SCHEMA olist_bronze;

CREATE OR REPLACE TABLE customers AS
SELECT *, _metadata.file_path AS _source_file, current_timestamp() AS _loaded_at
FROM read_files('/Volumes/workspace/olist_bronze/raw_files/olist_customers_dataset.csv',
                format => 'csv', header => true);

CREATE OR REPLACE TABLE geolocation AS
SELECT *, _metadata.file_path AS _source_file, current_timestamp() AS _loaded_at
FROM read_files('/Volumes/workspace/olist_bronze/raw_files/olist_geolocation_dataset.csv',
                format => 'csv', header => true);

CREATE OR REPLACE TABLE order_items AS
SELECT *, _metadata.file_path AS _source_file, current_timestamp() AS _loaded_at
FROM read_files('/Volumes/workspace/olist_bronze/raw_files/olist_order_items_dataset.csv',
                format => 'csv', header => true);

CREATE OR REPLACE TABLE order_payments AS
SELECT *, _metadata.file_path AS _source_file, current_timestamp() AS _loaded_at
FROM read_files('/Volumes/workspace/olist_bronze/raw_files/olist_order_payments_dataset.csv',
                format => 'csv', header => true);

-- reviews: comments contain line breaks and quotes -> multiLine + escape
CREATE OR REPLACE TABLE order_reviews AS
SELECT *, _metadata.file_path AS _source_file, current_timestamp() AS _loaded_at
FROM read_files('/Volumes/workspace/olist_bronze/raw_files/olist_order_reviews_dataset.csv',
                format => 'csv', header => true, multiLine => true, escape => '"');

CREATE OR REPLACE TABLE orders AS
SELECT *, _metadata.file_path AS _source_file, current_timestamp() AS _loaded_at
FROM read_files('/Volumes/workspace/olist_bronze/raw_files/olist_orders_dataset.csv',
                format => 'csv', header => true);

CREATE OR REPLACE TABLE products AS
SELECT *, _metadata.file_path AS _source_file, current_timestamp() AS _loaded_at
FROM read_files('/Volumes/workspace/olist_bronze/raw_files/olist_products_dataset.csv',
                format => 'csv', header => true);

CREATE OR REPLACE TABLE sellers AS
SELECT *, _metadata.file_path AS _source_file, current_timestamp() AS _loaded_at
FROM read_files('/Volumes/workspace/olist_bronze/raw_files/olist_sellers_dataset.csv',
                format => 'csv', header => true);

CREATE OR REPLACE TABLE category_translation AS
SELECT *, _metadata.file_path AS _source_file, current_timestamp() AS _loaded_at
FROM read_files('/Volumes/workspace/olist_bronze/raw_files/product_category_name_translation.csv',
                format => 'csv', header => true,
                schema => 'product_category_name STRING, product_category_name_english STRING');                