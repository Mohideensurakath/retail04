WITH orders AS (

    SELECT *
    FROM {{ ref('int_orders') }}

),

lineitem AS (

    SELECT *
    FROM {{ ref('int_lineitem') }}

)

SELECT
    o.order_key,
    o.customer_key,
    l.part_key,
    l.supplier_key,

    o.order_date,
    o.order_priority,

    l.quantity,
    l.extended_price,
    l.discount,
    l.tax,

    l.net_price,
    l.tax_amount,
    l.delivery_status

FROM orders o
LEFT JOIN lineitem l
    ON o.order_key = l.order_key