WITH source AS (

    SELECT *
    FROM {{ source('raw', 'parts_flattened') }}

)

SELECT
    p_partkey        AS part_key,
    p_name           AS part_name,
    brand            AS brand_name,
    manufacturer     AS manufacturer_name,
    p_container      AS container_type,
    p_comment        AS part_comment,
    p_retailprice    AS retail_price,
    p_size           AS part_size,
    p_type           AS part_type,
    p_updated        AS updated_timestamp

FROM source