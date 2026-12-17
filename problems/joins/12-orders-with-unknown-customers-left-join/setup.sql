-- Every Order With Its Customer (LEFT JOIN)
-- Problem and online runner: https://sikhonow.in/sql-practice/orders-with-unknown-customers-left-join

CREATE TABLE customers (customer_id INTEGER, name TEXT, city TEXT);
INSERT INTO customers VALUES
(1, 'Ritu Sharma', 'Jaipur'),
(2, 'Aman Gill', 'Ludhiana'),
(3, 'Swati Kulkarni', 'Nashik'),
(4, 'Joseph Mathew', 'Kochi');
CREATE TABLE orders (order_id INTEGER, customer_id INTEGER, amount INTEGER);
INSERT INTO orders VALUES
(201, 1, 540),
(202, 3, 1290),
(203, 7, 860),
(204, 2, 230),
(205, NULL, 410),
(206, 1, 999),
(207, 9, 150),
(208, 4, 720);
