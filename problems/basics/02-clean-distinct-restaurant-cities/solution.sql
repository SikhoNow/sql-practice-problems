-- Clean List of Restaurant Cities: reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/clean-distinct-restaurant-cities

SELECT DISTINCT LOWER(TRIM(city)) AS city
FROM restaurants
WHERE city IS NOT NULL
ORDER BY city;
