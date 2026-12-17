-- Headcount per Department, Including Empty Ones
-- Problem and online runner: https://sikhonow.in/sql-practice/department-headcount-including-empty

CREATE TABLE departments (dept_id INTEGER, dept_name TEXT, location TEXT);
INSERT INTO departments VALUES
(10, 'Analytics', 'Bengaluru'),
(20, 'Finance', 'Mumbai'),
(30, 'Legal', 'Delhi'),
(40, 'Operations', 'Gurugram'),
(50, 'Design', 'Pune');
CREATE TABLE employees (emp_id INTEGER, name TEXT, dept_id INTEGER, salary INTEGER);
INSERT INTO employees VALUES
(1, 'Ishaan Batra', 10, 1200000),
(2, 'Kriti Saxena', 10, 950000),
(3, 'Om Prakash', 20, 800000),
(4, 'Lakshmi Narayan', 40, 600000),
(5, 'Zoya Siddiqui', 40, 650000),
(6, 'Ravi Teja', 40, 550000),
(7, 'Mansi Ghosh', NULL, 700000),
(8, 'Tarun Kapoor', 10, 1500000),
(9, 'Jaya Prasad', 20, 900000);
