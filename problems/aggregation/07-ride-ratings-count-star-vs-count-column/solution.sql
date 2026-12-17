-- Rated Rides per City: COUNT(*) vs COUNT(column): reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/ride-ratings-count-star-vs-count-column

SELECT city,
       COUNT(*) AS total_rides,
       COUNT(rating) AS rated_rides,
       ROUND(AVG(rating), 2) AS avg_rating
FROM rides
GROUP BY city
ORDER BY city;
