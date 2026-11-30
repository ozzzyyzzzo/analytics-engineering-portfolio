with orders as (
    select * from {{ ref('fct_orders') }}
),

customers as (
    select * from {{ ref('stg_olist__customers') }}
),

-- customer_id is per order, so pick each person's most recent location
latest_location as (
    select
        c.customer_unique_id,
        c.city,
        c.state,
        row_number() over (partition by c.customer_unique_id
                           order by o.purchased_at desc) as rn
    from customers c
    join {{ ref('stg_olist__orders') }} o on o.customer_id = c.customer_id
),

order_stats as (
    select
        customer_unique_id,
        min(purchased_at)   as first_order_at,
        max(purchased_at)   as last_order_at,
        count(*)            as order_count,
        sum(payment_amount) as lifetime_value
    from orders
    group by customer_unique_id
)

select
    s.customer_unique_id,
    l.city,
    l.state,
    s.first_order_at,
    s.last_order_at,
    s.order_count,
    s.lifetime_value,
    s.order_count > 1 as is_repeat_customer
from order_stats s
left join latest_location l
       on l.customer_unique_id = s.customer_unique_id
      and l.rn = 1