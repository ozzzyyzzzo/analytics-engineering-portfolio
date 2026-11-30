select
    order_id,
    payment_sequential,                              -- 1st, 2nd… payment for the order
    payment_type,
    payment_installments,
    cast(payment_value as decimal(10,2)) as payment_value
from {{ source('olist', 'payments') }}