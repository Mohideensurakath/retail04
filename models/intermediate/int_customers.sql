WITH customer AS (
    SELECT * FROM {{ ref('stg_customers') }}
)

SELECT
    customer_key,
    customer_name,
    customer_phone,
    customer_address,
    nation_key,
    market_segment,
    account_balance,
    customer_comment,
    updated_timestamp,

    CASE
        WHEN account_balance > 10000 THEN 'HIGH VALUE'
        WHEN account_balance > 5000 THEN 'MEDIUM VALUE'
        ELSE 'LOW VALUE'
    END AS customer_category,

    CASE
        WHEN account_balance >= 0 THEN 'ACTIVE'
        ELSE 'INACTIVE'
    END AS customer_status

FROM customer