-- Customers Who Bought Every Staple Item: reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/customers-who-bought-every-staple

WITH staples AS (
  SELECT product_id FROM products WHERE category = 'Staples'
)
SELECT pu.customer_name
FROM purchases pu
JOIN staples s ON s.product_id = pu.product_id
GROUP BY pu.customer_name
HAVING COUNT(DISTINCT pu.product_id) = (SELECT COUNT(*) FROM staples)
ORDER BY pu.customer_name;
