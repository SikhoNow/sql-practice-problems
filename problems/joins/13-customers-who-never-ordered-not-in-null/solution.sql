-- Customers Who Never Ordered (NOT IN Trap): reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/customers-who-never-ordered-not-in-null

SELECT c.customer_id, c.name
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL
ORDER BY c.customer_id;
