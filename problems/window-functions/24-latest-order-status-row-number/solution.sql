-- Latest Status of Each Order (Deduplicate History): reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/latest-order-status-row-number

WITH ranked AS (
  SELECT order_id, status, updated_at,
         ROW_NUMBER() OVER (PARTITION BY order_id ORDER BY updated_at DESC) AS rn
  FROM order_status_log
)
SELECT order_id, status, updated_at
FROM ranked
WHERE rn = 1
ORDER BY order_id;
