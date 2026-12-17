-- CSE and ECE Students With 60 to 75 in DBMS: reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/dbms-marks-and-or-precedence

SELECT roll_no, student_name, branch, marks
FROM college_marks
WHERE subject = 'DBMS'
  AND branch IN ('CSE', 'ECE')
  AND marks BETWEEN 60 AND 75
ORDER BY roll_no;
