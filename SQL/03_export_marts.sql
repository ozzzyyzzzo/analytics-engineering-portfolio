-- Export dbt marts to Parquet for Power BI
COPY main.fct_orders      TO 'exports/fct_orders.parquet'      (FORMAT parquet);
COPY main.fct_order_items TO 'exports/fct_order_items.parquet' (FORMAT parquet);
COPY main.dim_customers   TO 'exports/dim_customers.parquet'   (FORMAT parquet);
COPY main.dim_products    TO 'exports/dim_products.parquet'    (FORMAT parquet);
COPY main.dim_date        TO 'exports/dim_date.parquet'        (FORMAT parquet);