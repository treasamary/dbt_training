WITH orders AS (
    SELECT
        order_id,
        order_status
    FROM {{ ref('fct_orders') }}
),
status_map AS (
    SELECT
        order_status,
        status_group
    FROM {{ ref('order_status_map') }}
),
joined AS (
    SELECT
        o.order_id,
        o.order_status,
        m.status_group
    FROM orders o
    LEFT JOIN status_map m
        ON o.order_status = m.order_status
),
final AS (
    SELECT
        status_group,
        COUNT(*) AS order_count
    FROM joined
    GROUP BY status_group
)
SELECT
    status_group,
    order_count
FROM final
ORDER BY order_count DESC;
