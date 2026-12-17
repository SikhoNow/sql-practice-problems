# Headcount per Department, Including Empty Ones

**Topic:** Joins | **Difficulty:** Medium | **Run it online:** [sikhonow.in/sql-practice/department-headcount-including-empty](https://sikhonow.in/sql-practice/department-headcount-including-empty)

## Scenario
An HR analyst at a mid-size company in Gurugram is preparing the annual workforce plan. Two departments were created recently and have no one yet, and one new joiner has not been assigned a department. Salaries are annual CTC in rupees.

## Task
Return dept_name, headcount and total_salary for every department, including departments with no employees (headcount 0 and total_salary 0). Sort by dept_name.

## Tables
- `departments`: dept_id, dept_name, location
- `employees`: emp_id, name, dept_id (NULL if not assigned yet), salary (annual CTC, rupees)

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. Every department must appear, so departments is the left table.
2. For an empty department, the LEFT JOIN still produces one row, with NULLs for the employee columns.
3. COUNT(*) counts that row. COUNT(e.emp_id) does not. SUM of only NULLs is NULL, not 0.

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/department-headcount-including-empty), where you can also run your query in the browser and check it.

## Interview follow-ups
- Add a row for employees with no department, labelled 'Unassigned'.
- Show the average salary per department, with NULL for empty ones.
- List departments whose total salary is above the company average department total.
