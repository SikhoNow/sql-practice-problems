-- Headcount per Department, Including Empty Ones: reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/department-headcount-including-empty

SELECT d.dept_name,
       COUNT(e.emp_id) AS headcount,
       COALESCE(SUM(e.salary), 0) AS total_salary
FROM departments d
LEFT JOIN employees e ON e.dept_id = d.dept_id
GROUP BY d.dept_id, d.dept_name
ORDER BY d.dept_name;
