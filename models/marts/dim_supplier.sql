WITH supplier AS (

    SELECT *
    FROM {{ ref('int_supplier') }}

)

SELECT
    supplier_id,
    supplier_name,
    supplier_phone,
    supplier_address,
    nation_key,
    supplier_status

FROM supplier