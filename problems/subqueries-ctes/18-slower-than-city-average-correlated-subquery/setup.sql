-- Deliveries Slower Than Their City Average
-- Problem and online runner: https://sikhonow.in/sql-practice/slower-than-city-average-correlated-subquery

CREATE TABLE deliveries (order_id INTEGER, city TEXT, restaurant TEXT, delivery_minutes INTEGER);
INSERT INTO deliveries VALUES
(1, 'Bengaluru', 'Meghana Foods', 25),
(2, 'Bengaluru', 'Truffles', 40),
(3, 'Bengaluru', 'Vidyarthi Bhavan', 31),
(4, 'Bengaluru', 'Meghana Foods', 52),
(5, 'Mumbai', 'Bademiya', 45),
(6, 'Mumbai', 'Cafe Madras', 38),
(7, 'Mumbai', 'Bademiya', 60),
(8, 'Mumbai', 'Cafe Madras', NULL),
(9, 'Chennai', 'Murugan Idli', 22),
(10, 'Chennai', 'Saravana Bhavan', 28),
(11, 'Chennai', 'Murugan Idli', 30);
