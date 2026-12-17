# Employees Who Earn More Than Their Manager

**Topic:** Joins | **Difficulty:** Medium | **Run it online:** [sikhonow.in/sql-practice/employees-earning-more-than-manager](https://sikhonow.in/sql-practice/employees-earning-more-than-manager)

## Scenario
During salary benchmarking at an IT services company in Chennai, HR wants to spot pay inversions: people paid more than the manager they report to. The CEO has no manager, and one employee still points to a manager who has left.

## Task
Return employee, employee_salary, manager and manager_salary for every employee whose salary is strictly greater than their direct manager's. Sort by employee name.

## Tables
- `employees`: emp_id, name, manager_id (emp_id of the manager; NULL for the CEO), salary (annual, rupees)

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. Use the same table twice with two aliases: e for the employee and m for the manager.
2. The employee's manager_id points to the manager's emp_id.
3. Strictly greater means Leela Rao, who earns the same as her manager, is not included.

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/employees-earning-more-than-manager), where you can also run your query in the browser and check it.

## Interview follow-ups
- List every employee with their manager's name, showing 'No manager' where needed.
- Find managers with more than two direct reports.
- Find employees whose manager_id points to someone who is not in the table.
