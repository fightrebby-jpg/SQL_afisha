WITH event_type AS (
    SELECT
        e.event_type_main,
        SUM(p.revenue) AS total_revenue,
        COUNT(p.order_id) AS total_orders,
        AVG(p.revenue) AS avg_revenue_per_order,
        COUNT(DISTINCT e.event_name_code) AS total_event_name,
        AVG(p.tickets_count) AS avg_tickets,
        SUM(p.revenue) / SUM(p.tickets_count) AS avg_ticket_revenue
    FROM afisha.purchases p
    JOIN afisha.events e ON p.event_id = e.event_id
    WHERE currency_code = 'rub'
    GROUP BY e.event_type_main
)
SELECT
    event_type_main,
    total_revenue,
    total_orders,
    avg_revenue_per_order,
    total_event_name,
    avg_tickets,
    avg_ticket_revenue,
    ROUND((total_revenue*1.0 / SUM(total_revenue) OVER())::numeric,3) AS revenue_share
FROM event_type
ORDER BY total_orders DESC;