-- Full Reporting Chain With a Recursive CTE
-- Problem and online runner: https://sikhonow.in/sql-practice/reporting-chain-recursive-cte

CREATE TABLE employees (emp_id INTEGER, name TEXT, title TEXT, manager_id INTEGER);
INSERT INTO employees VALUES
(1, 'Anil Mehra', 'CEO', NULL),
(2, 'Priya Raman', 'VP Analytics', 1),
(3, 'Kartik Bose', 'VP Sales', 1),
(4, 'Harini Subramaniam', 'Analytics Manager', 2),
(5, 'Devendra Yadav', 'BI Lead', 2),
(6, 'Sana Mirza', 'Data Analyst', 4),
(7, 'Abhishek Tiwari', 'Data Analyst', 4),
(8, 'Rina Paul', 'BI Developer', 5),
(9, 'Tushar Patel', 'Sales Manager', 3),
(10, 'Nilesh Pawar', 'Junior Analyst', 6),
(11, 'Komal Sharma', 'Sales Executive', 9);
