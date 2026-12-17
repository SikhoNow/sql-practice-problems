-- Deliveries Slower Than Their City Average: reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/slower-than-city-average-correlated-subquery

SELECT d.order_id, d.city, d.delivery_minutes
FROM deliveries d
WHERE d.delivery_minutes > (
  SELECT AVG(d2.delivery_minutes)
  FROM deliveries d2
  WHERE d2.city = d.city
)
ORDER BY d.order_id;
