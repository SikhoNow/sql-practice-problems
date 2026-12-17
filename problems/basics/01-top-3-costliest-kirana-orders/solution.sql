-- Top 3 Costliest Kirana Orders: reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/top-3-costliest-kirana-orders

SELECT order_id, customer_name, amount
FROM kirana_orders
ORDER BY amount DESC, order_id ASC
LIMIT 3;
