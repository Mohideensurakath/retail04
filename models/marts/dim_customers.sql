WITH customer AS (

    SELECT *
    FROM {{ ref('int_customers') }}

)

SELECT
    customer_key,
    customer_name,
    customer_phone,
    customer_address,
    nation_key,
    market_segment,
    customer_category,
    customer_status

FROM customer