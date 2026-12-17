-- Customers Who Never Ordered (NOT IN Trap)
-- Problem and online runner: https://sikhonow.in/sql-practice/customers-who-never-ordered-not-in-null

CREATE TABLE customers (customer_id INTEGER, name TEXT, city TEXT);
INSERT INTO customers VALUES
(1, 'Kunal Joshi', 'Pune'),
(2, 'Divya Menon', 'Kochi'),
(3, 'Arif Khan', 'Lucknow'),
(4, 'Pallavi Das', 'Kolkata'),
(5, 'Gaurav Malhotra', 'Delhi'),
(6, 'Shruti Bhat', 'Mangaluru'),
(7, 'Yash Thakur', 'Shimla'),
(8, 'Bhavna Rao', 'Hyderabad');
CREATE TABLE orders (order_id INTEGER, customer_id INTEGER, restaurant TEXT, amount INTEGER);
INSERT INTO orders VALUES
(1, 1, 'Rolls Mania', 240),
(2, 3, 'Tunday Kababi', 560),
(3, NULL, 'Dosa Plaza', 180),
(4, 1, 'Dosa Plaza', 150),
(5, 5, 'Biryani Blues', 420),
(6, 8, 'Paradise', 610),
(7, 3, 'Rolls Mania', 200),
(8, NULL, 'Biryani Blues', 380),
(9, 5, 'Dosa Plaza', 90);
