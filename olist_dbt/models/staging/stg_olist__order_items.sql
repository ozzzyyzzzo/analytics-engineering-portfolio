select
    order_id,
    order_item_id,                                   -- line number within the order (1, 2, 3…)
    product_id,
    seller_id,
    cast(shipping_limit_date as timestamp) as shipping_limit_at,
    cast(price         as decimal(10,2))   as item_price,
    cast(freight_value as decimal(10,2))   as freight_value
from {{ source('olist', 'order_items') }}