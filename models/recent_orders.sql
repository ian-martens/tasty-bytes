{{ config(matarialized='incremental') }}

WITH recent_orders AS (
    SELECT
        DATEADD(year, 31, o_orderdate) AS order_date,
        SUM(o_totalprice) AS total_revenue,
        COUNT(o_orderkey) AS total_orders
    FROM SNOWFLAKE_SAMPLE_DATA.TPCH_SF100.ORDERS
    WHERE YEAR(o_orderdate) = 1994
    GROUP BY 1
)

SELECT
    order_date,
    total_revenue,
    total_orders
FROM recent_orders
{% if is_incremental() %}
    WHERE order_date BETWEEN CURRENT_DATE - INTERVAL '29 days' AND CURRENT_DATE
{% endif %}
ORDER BY order_date
