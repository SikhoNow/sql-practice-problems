-- Slow Restaurants: WHERE vs HAVING
-- Problem and online runner: https://sikhonow.in/sql-practice/restaurants-having-delivered-orders

CREATE TABLE food_orders (order_id INTEGER, restaurant TEXT, status TEXT, delivery_minutes INTEGER);
INSERT INTO food_orders VALUES
(1, 'Biryani Blues', 'DELIVERED', 42),
(2, 'Biryani Blues', 'DELIVERED', 38),
(3, 'Biryani Blues', 'CANCELLED', NULL),
(4, 'Rolls Mania', 'DELIVERED', 28),
(5, 'Rolls Mania', 'DELIVERED', 31),
(6, 'Rolls Mania', 'DELIVERED', 25),
(7, 'Rolls Mania', 'DELIVERED', 30),
(8, 'Dosa Plaza', 'DELIVERED', 36),
(9, 'Dosa Plaza', 'DELIVERED', 44),
(10, 'Dosa Plaza', 'DELIVERED', 33),
(11, 'Punjabi Tadka', 'DELIVERED', 52),
(12, 'Punjabi Tadka', 'DELIVERED', 47),
(13, 'Punjabi Tadka', 'DELIVERED', 39),
(14, 'Punjabi Tadka', 'CANCELLED', NULL),
(15, 'Punjabi Tadka', 'DELIVERED', 42);
