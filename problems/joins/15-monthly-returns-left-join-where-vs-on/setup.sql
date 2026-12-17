-- November Returns per Product: ON vs WHERE
-- Problem and online runner: https://sikhonow.in/sql-practice/monthly-returns-left-join-where-vs-on

CREATE TABLE products (product_id INTEGER, name TEXT, category TEXT);
INSERT INTO products VALUES
(1, 'Cotton Kurta', 'Apparel'),
(2, 'Wireless Earbuds', 'Electronics'),
(3, 'Steel Tiffin Box', 'Kitchen'),
(4, 'Running Shoes', 'Footwear'),
(5, 'Silk Saree', 'Apparel'),
(6, 'Phone Cover', 'Electronics');
CREATE TABLE returns (return_id INTEGER, product_id INTEGER, return_date TEXT, reason TEXT);
INSERT INTO returns VALUES
(1, 1, '2026-11-03', 'Size issue'),
(2, 1, '2026-11-18', 'Size issue'),
(3, 2, '2026-10-29', 'Defective'),
(4, 4, '2026-11-11', 'Wrong colour'),
(5, 5, '2026-11-21', 'Damaged in transit'),
(6, 5, '2026-12-01', 'Changed mind'),
(7, 1, '2026-10-05', 'Size issue'),
(8, 4, '2026-11-30', 'Size issue');
