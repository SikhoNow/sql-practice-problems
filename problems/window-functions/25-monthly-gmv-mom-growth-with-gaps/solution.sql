-- Month-over-Month GMV Growth With Missing Months: reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/monthly-gmv-mom-growth-with-gaps

WITH RECURSIVE months(m) AS (
  SELECT '2026-01'
  UNION ALL
  SELECT strftime('%Y-%m', m || '-01', '+1 month') FROM months WHERE m < '2026-06'
), totals AS (
  SELECT strftime('%Y-%m', order_date) AS m, SUM(amount) AS gmv
  FROM food_orders
  GROUP BY 1
), monthly AS (
  SELECT months.m AS month, COALESCE(totals.gmv, 0) AS gmv
  FROM months LEFT JOIN totals ON totals.m = months.m
)
SELECT month, gmv,
       LAG(gmv) OVER (ORDER BY month) AS prev_gmv,
       ROUND(100.0 * (gmv - LAG(gmv) OVER (ORDER BY month))
             / NULLIF(LAG(gmv) OVER (ORDER BY month), 0), 1) AS pct_change
FROM monthly
ORDER BY month;
