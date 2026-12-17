-- Employees Who Earn More Than Their Manager
-- Problem and online runner: https://sikhonow.in/sql-practice/employees-earning-more-than-manager

CREATE TABLE employees (emp_id INTEGER, name TEXT, manager_id INTEGER, salary INTEGER);
INSERT INTO employees VALUES
(1, 'Sudha Krishnan', NULL, 4500000),
(2, 'Vikram Rathore', 1, 2800000),
(3, 'Nandini Ghosh', 1, 3100000),
(4, 'Rajat Sethi', 2, 2900000),
(5, 'Fatima Begum', 2, 1800000),
(6, 'Arvind Pillai', 3, 3300000),
(7, 'Sameer Kulkarni', 3, 2100000),
(8, 'Leela Rao', 2, 2800000),
(9, 'Chirag Desai', 99, 2000000);
