SELECT
    r.region_name,
    SUM(p.revenue) total_revenue,
    COUNT(p.order_id) total_orders,
    COUNT(DISTINCT p.user_id) total_users,
    SUM(p.tickets_count) total_tickets,
    SUM(p.revenue) / SUM(p.tickets_count) one_ticket_cost
FROM afisha.purchases p
JOIN afisha.events e ON p.event_id = e.event_id
JOIN afisha.city c ON e.city_id = c.city_id
JOIN afisha.regions r ON c.region_id = r.region_id
WHERE currency_code = 'rub'
GROUP BY r.region_name
ORDER BY total_revenue DESC
LIMIT 7;
