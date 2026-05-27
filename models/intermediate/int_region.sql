WITH region AS (
    SELECT * FROM {{ ref('stg_region') }}
)

SELECT
    region_key,
    region_name,
    region_comment,

    CASE
        WHEN region_name IS NOT NULL THEN 'VALID'
        ELSE 'INVALID'
    END AS region_status

FROM region