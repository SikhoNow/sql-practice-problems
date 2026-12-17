# CSE and ECE Students With 60 to 75 in DBMS

**Topic:** Filtering | **Difficulty:** Easy | **Run it online:** [sikhonow.in/sql-practice/dbms-marks-and-or-precedence](https://sikhonow.in/sql-practice/dbms-marks-and-or-precedence)

## Scenario
A college in Pune is offering a free DBMS revision workshop for students who passed but are close to the cut-off. The training and placement cell only has seats for CSE and ECE students this semester.

## Task
Return roll_no, student_name, branch and marks for CSE or ECE students who scored between 60 and 75 (both included) in DBMS. Sort by roll_no.

## Tables
- `college_marks`: roll_no, student_name, branch (CSE / ECE / MECH / IT), subject, marks (NULL if absent)

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. There are three conditions: the subject, the branch and the marks range. All three must be true.
2. AND is evaluated before OR. If you write the two branches with OR, wrap them in brackets, or use `branch IN ('CSE', 'ECE')`.
3. `BETWEEN 60 AND 75` includes both 60 and 75.

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/dbms-marks-and-or-precedence), where you can also run your query in the browser and check it.

## Interview follow-ups
- Count how many students in each branch fall in this band.
- List students who were absent (NULL marks) in any subject.
- Return students who scored 60 to 75 in DBMS but above 75 in OS (hint: self-join or conditional aggregation).
