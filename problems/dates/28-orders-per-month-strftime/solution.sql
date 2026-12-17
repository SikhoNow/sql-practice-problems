-- Orders and Revenue per Month: reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/orders-per-month-strftime

SELECT strftime('%Y-%m', order_date) AS month,
       COUNT(*) AS orders,
       SUM(amount) AS revenue
FROM kirana_orders
GROUP BY month
ORDER BY month;
