# Second Highest Salary (With Ties)

**Topic:** Subqueries & CTEs | **Difficulty:** Medium | **Run it online:** [sikhonow.in/sql-practice/second-highest-salary-with-ties](https://sikhonow.in/sql-practice/second-highest-salary-with-ties)

## Scenario
A start-up in Noida is preparing promotion letters. HR wants to know who is on the second-highest pay level. Two leaders share the top salary, two people share the next level, and one intern has no salary recorded yet.

## Task
Return name and salary of every employee who earns the second-highest distinct salary. Sort by name.

## Tables
- `employees`: emp_id, name, department, salary (annual, rupees; NULL if not set)

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. The second-highest distinct salary is the highest salary that is less than the maximum.
2. Nest two subqueries: MAX of salaries below MAX(salary).
3. Then return everyone whose salary equals that value.

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/second-highest-salary-with-ties), where you can also run your query in the browser and check it.

## Interview follow-ups
- Find the second-highest salary in each department.
- Generalise to the Nth highest salary. What should the query return if N is larger than the number of distinct salaries?
- Return NULL (one row) instead of no rows when there is no second-highest salary.
