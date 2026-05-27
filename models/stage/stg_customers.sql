WITH source AS (

    SELECT *
    FROM {{ source('raw', 'customer') }}

)

SELECT
    c_custkey      AS customer_key,
    c_name         AS customer_name,
    c_phone        AS customer_phone,
    c_address      AS customer_address,
    c_nationkey    AS nation_key,
    c_mktsegment   AS market_segment,
    c_acctbal      AS account_balance,
    c_comment      AS customer_comment,
    c_updated      AS updated_timestamp

FROM source