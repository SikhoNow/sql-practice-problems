-- Rated Rides per City: COUNT(*) vs COUNT(column)
-- Problem and online runner: https://sikhonow.in/sql-practice/ride-ratings-count-star-vs-count-column

CREATE TABLE rides (ride_id INTEGER, city TEXT, fare INTEGER, rating INTEGER);
INSERT INTO rides VALUES
(1, 'Bengaluru', 212, 5),
(2, 'Bengaluru', 148, NULL),
(3, 'Bengaluru', 390, 4),
(4, 'Bengaluru', 96, 3),
(5, 'Mumbai', 260, 4),
(6, 'Mumbai', 180, NULL),
(7, 'Mumbai', 520, NULL),
(8, 'Mumbai', 140, 5),
(9, 'Delhi', 300, 2),
(10, 'Delhi', 210, 4),
(11, 'Delhi', 175, 5),
(12, 'Kolkata', 120, NULL);
