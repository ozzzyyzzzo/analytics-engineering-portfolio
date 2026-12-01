with items as (
    select * from {{ ref('stg_olist__order_items') }}
),

orders as (
    select order_id, customer_unique_id, order_date, order_status
    from {{ ref('fct_orders') }}
)

select
    i.order_id,
    i.order_item_id,
    o.customer_unique_id,
    i.product_id,
    i.seller_id,
    o.order_date,
    o.order_status,
    i.item_price,
    i.freight_value,
    i.item_price + i.freight_value as item_total
from items i
join orders o on o.order_id = i.order_id