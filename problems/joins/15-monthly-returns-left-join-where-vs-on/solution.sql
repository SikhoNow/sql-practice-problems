-- November Returns per Product: ON vs WHERE: reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/monthly-returns-left-join-where-vs-on

SELECT p.product_id, p.name, COUNT(r.return_id) AS nov_returns
FROM products p
LEFT JOIN returns r
  ON r.product_id = p.product_id
 AND r.return_date BETWEEN '2026-11-01' AND '2026-11-30'
GROUP BY p.product_id, p.name
ORDER BY p.product_id;
