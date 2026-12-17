-- Longest Daily Practice Streak (Gaps and Islands): reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/longest-practice-streak-gaps-and-islands

WITH days AS (
  SELECT DISTINCT student, practice_date FROM practice_log
), grouped AS (
  SELECT student, practice_date,
         julianday(practice_date)
           - ROW_NUMBER() OVER (PARTITION BY student ORDER BY practice_date) AS grp
  FROM days
), streaks AS (
  SELECT student, COUNT(*) AS streak_days,
         MIN(practice_date) AS streak_start, MAX(practice_date) AS streak_end
  FROM grouped
  GROUP BY student, grp
), best AS (
  SELECT *, ROW_NUMBER() OVER (PARTITION BY student ORDER BY streak_days DESC, streak_start) AS rn
  FROM streaks
)
SELECT student, streak_days, streak_start, streak_end
FROM best
WHERE rn = 1
ORDER BY streak_days DESC, student;
