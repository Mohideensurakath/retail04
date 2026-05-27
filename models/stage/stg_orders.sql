WITH source AS (

    SELECT *
    FROM {{ source('raw', 'orders') }}

)

SELECT
    o_orderkey       AS order_key,
    o_custkey        AS customer_key,
    o_orderstatus    AS order_status,
    o_totalprice     AS total_price,
    o_orderdate      AS order_date,
    o_orderpriority  AS order_priority,
    o_clerk          AS clerk_name,
    o_shippriority   AS ship_priority,
    o_comment        AS order_comment

FROM source