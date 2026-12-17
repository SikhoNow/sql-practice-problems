-- Every Order With Its Customer (LEFT JOIN): reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/orders-with-unknown-customers-left-join

SELECT o.order_id,
       COALESCE(c.name, 'Unknown') AS customer_name,
       o.amount
FROM orders o
LEFT JOIN customers c ON c.customer_id = o.customer_id
ORDER BY o.order_id;
