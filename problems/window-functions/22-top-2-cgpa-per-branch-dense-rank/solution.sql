-- Top 2 CGPAs per Branch (Ties Included): reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/top-2-cgpa-per-branch-dense-rank

WITH ranked AS (
  SELECT branch, name, cgpa,
         DENSE_RANK() OVER (PARTITION BY branch ORDER BY cgpa DESC) AS rnk
  FROM semester_results
  WHERE cgpa IS NOT NULL
)
SELECT branch, name, cgpa, rnk
FROM ranked
WHERE rnk <= 2
ORDER BY branch, rnk, name;
