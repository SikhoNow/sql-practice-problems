-- Kirana Revenue by Category
-- Problem and online runner: https://sikhonow.in/sql-practice/kirana-revenue-by-category

CREATE TABLE kirana_order_items (order_id INTEGER, item_name TEXT, category TEXT, unit_price INTEGER, qty INTEGER);
INSERT INTO kirana_order_items VALUES
(1, 'Aashirvaad Atta 5kg', 'Staples', 260, 2),
(1, 'Amul Butter 500g', 'Dairy', 285, 1),
(2, 'Tata Salt 1kg', 'Staples', 28, 3),
(2, 'Maggi 12-pack', 'Snacks', 168, 1),
(3, 'Amul Taaza 1L', 'Dairy', 68, 4),
(3, 'Parle-G 800g', 'Snacks', 90, 2),
(4, 'Fortune Oil 1L', 'Staples', 165, 2),
(4, 'Haldiram Bhujia 400g', 'Snacks', 110, 3),
(5, 'Mother Dairy Curd 400g', 'Dairy', 45, 2),
(5, 'Surf Excel 1kg', 'Household', 140, 1),
(6, 'Vim Bar (pack of 3)', 'Household', 30, 5),
(6, 'Toor Dal 1kg', 'Staples', 160, 1);
