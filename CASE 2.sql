WITH set_config_precode AS (
  SELECT set_config('synchronize_seqscans', 'off', true)
),
device_stats AS (
    SELECT
        device_type_canonical,
        SUM(revenue) AS total_revenue,
        COUNT(order_id) AS total_orders,
        AVG(revenue) AS avg_revenue_per_order
    FROM afisha.purchases
    WHERE currency_code = 'rub'
    GROUP BY device_type_canonical
)
SELECT
    device_type_canonical,
    total_revenue,
    total_orders,
    avg_revenue_per_order,
    ROUND(
        (total_revenue * 1.0 / SUM(total_revenue) OVER())::numeric,
        3
    ) AS revenue_share
FROM device_stats
ORDER BY revenue_share DESC;