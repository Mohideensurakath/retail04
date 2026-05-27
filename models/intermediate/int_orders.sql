WITH orders AS (
    SELECT * FROM {{ ref('stg_orders') }}
)

SELECT
    order_key,
    customer_key,
    order_status,
    total_price,
    order_date,
    order_priority,
    clerk_name,
    ship_priority,
    order_comment,

    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,

    CASE
        WHEN total_price > 100000 THEN 'HIGH VALUE'
        WHEN total_price > 50000 THEN 'MEDIUM VALUE'
        ELSE 'LOW VALUE'
    END AS order_category

FROM orders