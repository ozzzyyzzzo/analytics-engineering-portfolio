select
    product_category_name,
    product_category_name_english as category_name_en
from {{ source('olist', 'category_translation') }}