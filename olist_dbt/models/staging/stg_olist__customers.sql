select
    customer_id,                                     -- one per ORDER
    customer_unique_id,                              -- the actual person
    customer_zip_code_prefix as zip_code_prefix,
    customer_city            as city,
    customer_state           as state
from {{ source('olist', 'customers') }}