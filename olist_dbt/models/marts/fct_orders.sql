with orders as (
    select * from {{ ref('stg_olist__orders') }}
),

-- aggregate child tables to ONE ROW PER ORDER before joining
items as (
    select
        order_id,
        count(*)           as item_count,
        sum(item_price)    as items_amount,
        sum(freight_value) as freight_amount
    from {{ ref('stg_olist__order_items') }}
    group by order_id
),

payments as (
    select
        order_id,
        count(*)           as payment_count,
        sum(payment_value) as payment_amount
    from {{ ref('stg_olist__payments') }}
    group by order_id
),

customers as (
    select customer_id, customer_unique_id
    from {{ ref('stg_olist__customers') }}
)

select
    o.order_id,
    c.customer_unique_id,
    o.order_status,
    o.purchased_at,
    cast(o.purchased_at as date)              as order_date,
    o.delivered_at,
    o.estimated_delivery_at,
    coalesce(i.item_count, 0)                 as item_count,
    coalesce(i.items_amount, 0)               as items_amount,
    coalesce(i.freight_amount, 0)             as freight_amount,
    coalesce(p.payment_amount, 0)             as payment_amount,
    date_diff('day', o.purchased_at, o.delivered_at) as delivery_days,
    coalesce(o.delivered_at > o.estimated_delivery_at, false) as is_late
from orders o
left join items     i on i.order_id    = o.order_id
left join payments  p on p.order_id    = o.order_id
left join customers c on c.customer_id = o.customer_id