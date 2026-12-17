-- Driver Fares and Tips Without Double Counting: reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/driver-earnings-join-fanout

WITH fares AS (
  SELECT driver_id, SUM(fare) AS total_fare FROM rides GROUP BY driver_id
), tip_totals AS (
  SELECT driver_id, SUM(amount) AS total_tips FROM tips GROUP BY driver_id
)
SELECT d.driver_id, d.name,
       COALESCE(f.total_fare, 0) AS total_fare,
       COALESCE(t.total_tips, 0) AS total_tips
FROM drivers d
LEFT JOIN fares f ON f.driver_id = d.driver_id
LEFT JOIN tip_totals t ON t.driver_id = d.driver_id
ORDER BY d.driver_id;
