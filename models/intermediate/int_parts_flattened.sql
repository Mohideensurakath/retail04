WITH parts AS (

    SELECT *
    FROM {{ ref('stg_parts_flattened') }}

)

SELECT
    part_key,
    part_name,
    brand_name,
    manufacturer_name,
    container_type,
    part_comment,
    retail_price,
    part_size,
    part_type,
    updated_timestamp,

    -- price categorization
    CASE
        WHEN retail_price > 1000 THEN 'PREMIUM'
        WHEN retail_price > 500 THEN 'STANDARD'
        ELSE 'BUDGET'
    END AS price_category,

    -- size categorization
    CASE
        WHEN part_size >= 40 THEN 'LARGE'
        WHEN part_size >= 20 THEN 'MEDIUM'
        ELSE 'SMALL'
    END AS size_category,

    -- data enrichment
    CURRENT_TIMESTAMP AS loaded_at,

    DATEDIFF('day', updated_timestamp, CURRENT_DATE()) AS days_since_update

FROM parts