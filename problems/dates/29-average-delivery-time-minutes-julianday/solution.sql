-- Average Delivery Time in Minutes: reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/average-delivery-time-minutes-julianday

SELECT restaurant,
       COUNT(*) AS delivered_orders,
       ROUND(AVG((julianday(delivered_at) - julianday(placed_at)) * 24 * 60), 1) AS avg_minutes
FROM food_orders
WHERE delivered_at IS NOT NULL
GROUP BY restaurant
ORDER BY avg_minutes;
