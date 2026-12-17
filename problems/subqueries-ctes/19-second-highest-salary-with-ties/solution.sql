-- Second Highest Salary (With Ties): reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/second-highest-salary-with-ties

SELECT name, salary
FROM employees
WHERE salary = (
  SELECT MAX(salary)
  FROM employees
  WHERE salary < (SELECT MAX(salary) FROM employees)
)
ORDER BY name;
