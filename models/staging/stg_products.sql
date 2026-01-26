with source as (
    -- Aquí usamos la fuente que definiste en el .yml
    select * from {{ source('retail_api', 'api_products') }}
)

select
    id as product_id,
    title as product_name,
    price,
    category,
    description,
    image as image_url
from source