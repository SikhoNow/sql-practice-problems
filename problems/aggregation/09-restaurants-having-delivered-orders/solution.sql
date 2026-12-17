-- Slow Restaurants: WHERE vs HAVING: reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/restaurants-having-delivered-orders

SELECT restaurant,
       COUNT(*) AS delivered_orders,
       ROUND(AVG(delivery_minutes), 1) AS avg_minutes
FROM food_orders
WHERE status = 'DELIVERED'
GROUP BY restaurant
HAVING COUNT(*) >= 3 AND AVG(delivery_minutes) > 35
ORDER BY avg_minutes DESC;
