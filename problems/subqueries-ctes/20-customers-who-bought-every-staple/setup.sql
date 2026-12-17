-- Customers Who Bought Every Staple Item
-- Problem and online runner: https://sikhonow.in/sql-practice/customers-who-bought-every-staple

CREATE TABLE products (product_id INTEGER, name TEXT, category TEXT);
INSERT INTO products VALUES
(1, 'Atta 5kg', 'Staples'),
(2, 'Rice 5kg', 'Staples'),
(3, 'Toor Dal 1kg', 'Staples'),
(4, 'Sugar 1kg', 'Staples'),
(5, 'Amul Butter 500g', 'Dairy'),
(6, 'Maggi 12-pack', 'Snacks');
CREATE TABLE purchases (purchase_id INTEGER, customer_name TEXT, product_id INTEGER);
INSERT INTO purchases VALUES
(1, 'Lakshmi', 1), (2, 'Lakshmi', 2), (3, 'Lakshmi', 3), (4, 'Lakshmi', 4),
(5, 'Harish', 1), (6, 'Harish', 1), (7, 'Harish', 2), (8, 'Harish', 3), (9, 'Harish', 5),
(10, 'Bina', 1), (11, 'Bina', 2), (12, 'Bina', 3), (13, 'Bina', 4), (14, 'Bina', 6),
(15, 'Raju', 2), (16, 'Raju', 3), (17, 'Raju', 4), (18, 'Raju', 5), (19, 'Raju', 6),
(20, 'Tara', 1), (21, 'Tara', 1), (22, 'Tara', 1), (23, 'Tara', 1);
