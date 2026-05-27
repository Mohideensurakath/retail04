WITH source AS (

    SELECT *
    FROM {{ source('raw', 'region') }}

)

SELECT
    r_regionkey   AS region_key,
    r_name        AS region_name,
    r_comment     AS region_comment

FROM source