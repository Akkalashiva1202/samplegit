-- Daily sales summary for the dashboard
SELECT
    order_date,
    region,
    total_orders,
    total_revenue,
    ROUND(total_revenue / total_orders, 2) AS avg_order_value
FROM sales_catalog.gold.daily_sales
WHERE order_date >= date_sub(current_date(), 30)
ORDER BY order_date DESC, region;
