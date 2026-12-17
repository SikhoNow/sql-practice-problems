-- Full Reporting Chain With a Recursive CTE: reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/reporting-chain-recursive-cte

WITH RECURSIVE team(emp_id, name, level) AS (
  SELECT emp_id, name, 1
  FROM employees
  WHERE manager_id = 2
  UNION ALL
  SELECT e.emp_id, e.name, t.level + 1
  FROM employees e
  JOIN team t ON e.manager_id = t.emp_id
)
SELECT name, level
FROM team
ORDER BY level, name;
