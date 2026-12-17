-- Clean List of Restaurant Cities
-- Problem and online runner: https://sikhonow.in/sql-practice/clean-distinct-restaurant-cities

CREATE TABLE restaurants (restaurant_id INTEGER, name TEXT, city TEXT, cuisine TEXT);
INSERT INTO restaurants VALUES
(1, 'Meghana Foods', 'Bengaluru', 'Andhra'),
(2, 'Vidyarthi Bhavan', 'bengaluru ', 'South Indian'),
(3, 'Truffles', ' Bengaluru', 'Cafe'),
(4, 'Vaishali', 'Pune', 'South Indian'),
(5, 'Bedekar Misal', 'PUNE', 'Maharashtrian'),
(6, 'Paradise Biryani', 'Hyderabad', 'Hyderabadi'),
(7, 'Shah Ghouse', 'Hyderabad', 'Hyderabadi'),
(8, 'Cloud Kitchen 42', NULL, 'North Indian'),
(9, 'Karim''s', 'Delhi', 'Mughlai'),
(10, 'Saravana Bhavan', 'Chennai ', 'South Indian');
