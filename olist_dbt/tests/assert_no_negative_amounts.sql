select order_id, items_amount, freight_amount, payment_amount
from {{ ref('fct_orders') }}
where items_amount < 0 or freight_amount < 0 or payment_amount < 0