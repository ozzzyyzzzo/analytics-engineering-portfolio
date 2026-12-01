with days as (
    select cast(range as date) as date_day
    from range(date '2016-01-01', date '2019-01-01', interval 1 day)
)

select
    date_day,
    year(date_day)                 as year,
    quarter(date_day)              as quarter,
    month(date_day)                as month,
    monthname(date_day)            as month_name,
    strftime(date_day, '%Y-%m')    as year_month,
    dayname(date_day)              as day_name,
    isodow(date_day)               as day_of_week,     -- 1 = Monday … 7 = Sunday
    isodow(date_day) in (6, 7)     as is_weekend
from days