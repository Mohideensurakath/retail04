WITH lineitem AS (
    SELECT * FROM {{ ref('stg_lineitem') }}
)

SELECT
    order_key,
    part_key,
    supplier_key,
    line_number,
    quantity,
    extended_price,
    discount,
    tax,
    return_flag,
    line_status,
    ship_date,
    commit_date,
    receipt_date,
    ship_instruction,
    ship_mode,
    line_comment,

    (extended_price * (1 - discount)) AS net_price,
    (extended_price * tax) AS tax_amount,

    DATEDIFF('day', ship_date, receipt_date) AS delivery_days,

    CASE
        WHEN receipt_date > commit_date THEN 'LATE'
        ELSE 'ON TIME'
    END AS delivery_status

FROM lineitem