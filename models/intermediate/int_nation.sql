WITH nation AS (
    SELECT * FROM {{ ref('stg_nation') }}
)

SELECT
    nation_key,
    nation_name,
    region_key,
    nation_comment,

    CASE
        WHEN region_key IS NOT NULL THEN 'VALID'
        ELSE 'INVALID'
    END AS nation_status

FROM nation