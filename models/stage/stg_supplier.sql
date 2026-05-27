WITH source AS (

    SELECT *
    FROM {{ source('raw', 'supplier') }}

)

SELECT
    s_suppkey    AS supplier_id,
    s_name       AS supplier_name,
    s_phone      AS supplier_phone,
    s_address    AS supplier_address,
    s_nationkey  AS nation_key,
    s_acctbal    AS account_balance,
    s_comment    AS supplier_comment

FROM source