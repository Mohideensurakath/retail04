WITH supplier AS (
    SELECT * FROM {{ ref('stg_supplier') }}
)

SELECT
    supplier_id,
    supplier_name,
    supplier_phone,
    supplier_address,
    nation_key,
    account_balance,
    supplier_comment,

    CASE
        WHEN account_balance > 0 THEN 'ACTIVE'
        ELSE 'INACTIVE'
    END AS supplier_status

FROM supplier