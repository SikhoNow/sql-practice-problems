-- Second Highest Salary (With Ties)
-- Problem and online runner: https://sikhonow.in/sql-practice/second-highest-salary-with-ties

CREATE TABLE employees (emp_id INTEGER, name TEXT, department TEXT, salary INTEGER);
INSERT INTO employees VALUES
(1, 'Meenakshi Sundaram', 'Data', 2400000),
(2, 'Rohan Kapoor', 'Data', 2400000),
(3, 'Pranav Joshi', 'Product', 1900000),
(4, 'Ayesha Khan', 'Data', 1900000),
(5, 'Deepa Nair', 'Sales', 1500000),
(6, 'Gurpreet Kaur', 'Sales', 1200000),
(7, 'Varun Iyer', 'Product', 1750000),
(8, 'Kabir Malhotra', 'Data', NULL),
(9, 'Sonal Verma', 'HR', 900000);
