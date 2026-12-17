-- Employees Who Earn More Than Their Manager: reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/employees-earning-more-than-manager

SELECT e.name AS employee, e.salary AS employee_salary,
       m.name AS manager, m.salary AS manager_salary
FROM employees e
JOIN employees m ON m.emp_id = e.manager_id
WHERE e.salary > m.salary
ORDER BY e.name;
