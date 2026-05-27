WITH fact_orders AS (

    SELECT *
    FROM {{ ref('fact_orders') }}

)

SELECT

    COUNT(DISTINCT order_key) AS total_orders,

    COUNT(DISTINCT customer_key) AS total_customers,

    SUM(net_price) AS total_revenue,

    AVG(net_price) AS avg_order_value,

    COUNT_IF(delivery_status = 'LATE') AS late_deliveries,

    COUNT_IF(delivery_status = 'ON TIME') AS ontime_deliveries

FROM fact_orders