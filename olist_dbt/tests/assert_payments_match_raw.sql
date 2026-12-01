with totals as (
    select
        (select sum(payment_amount) from {{ ref('fct_orders') }})       as fct_total,
        (select sum(payment_value)  from {{ source('olist', 'payments') }}) as raw_total
)
select * from totals
where abs(fct_total - raw_total) > 0.01