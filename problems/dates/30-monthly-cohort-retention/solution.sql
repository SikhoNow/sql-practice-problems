-- Monthly Cohort Retention (Next-Month Repeat Rate): reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/monthly-cohort-retention

WITH firsts AS (
  SELECT customer_id, strftime('%Y-%m', MIN(order_date)) AS cohort
  FROM orders
  GROUP BY customer_id
), came_back AS (
  SELECT DISTINCT f.customer_id
  FROM firsts f
  JOIN orders o
    ON o.customer_id = f.customer_id
   AND strftime('%Y-%m', o.order_date) = strftime('%Y-%m', f.cohort || '-01', '+1 month')
)
SELECT f.cohort,
       COUNT(*) AS cohort_size,
       COUNT(c.customer_id) AS retained,
       ROUND(100.0 * COUNT(c.customer_id) / COUNT(*), 1) AS retention_pct
FROM firsts f
LEFT JOIN came_back c ON c.customer_id = f.customer_id
GROUP BY f.cohort
ORDER BY f.cohort;
