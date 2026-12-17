-- Kirana Revenue by Category: reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/kirana-revenue-by-category

SELECT category, SUM(unit_price * qty) AS revenue
FROM kirana_order_items
GROUP BY category
ORDER BY revenue DESC;
