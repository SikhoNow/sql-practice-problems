-- IPL Season Strike Rate (Ratio of Sums): reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/ipl-strike-rate-ratio-of-sums

SELECT batter,
       SUM(runs) AS total_runs,
       SUM(balls) AS total_balls,
       ROUND(SUM(runs) * 100.0 / SUM(balls), 2) AS strike_rate
FROM batting
WHERE season = 2025
GROUP BY batter
HAVING SUM(balls) >= 30
ORDER BY strike_rate DESC, batter;
