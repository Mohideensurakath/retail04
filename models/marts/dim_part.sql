WITH parts AS (

    SELECT *
    FROM {{ ref('int_parts_flattened') }}

)

SELECT
    part_key,
    part_name,
    brand_name,
    manufacturer_name,
    container_type,
    retail_price,
    price_category,
    size_category

FROM parts