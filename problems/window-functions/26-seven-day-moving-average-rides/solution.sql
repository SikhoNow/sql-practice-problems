-- 7-Day Moving Average With Missing Days: reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/seven-day-moving-average-rides

SELECT ride_date, rides,
       ROUND(AVG(rides) OVER (
         ORDER BY julianday(ride_date)
         RANGE BETWEEN 6 PRECEDING AND CURRENT ROW
       ), 1) AS avg_7d
FROM daily_rides
ORDER BY ride_date;
