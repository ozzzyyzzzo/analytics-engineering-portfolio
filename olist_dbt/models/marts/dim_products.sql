with products as (
    select * from {{ ref('stg_olist__products') }}
),

translation as (
    select * from {{ ref('stg_olist__category_translation') }}
)

select
    p.product_id,
    p.product_category_name                                       as category_name_pt,
    coalesce(t.category_name_en, p.product_category_name, 'unknown') as category_name,
    p.photos_count,
    p.weight_g,
    p.length_cm,
    p.height_cm,
    p.width_cm
from products p
left join translation t
       on t.product_category_name = p.product_category_name