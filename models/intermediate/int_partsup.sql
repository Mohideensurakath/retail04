WITH partsupp AS (
    SELECT * FROM {{ ref('stg_partsup') }}
)

SELECT
    ps_partkey,
    ps_suppkey,
    ps_availqty,
    ps_supplycost,
    ps_comment,
    pn,

    (ps_availqty * ps_supplycost) AS total_supply_value

FROM partsupp