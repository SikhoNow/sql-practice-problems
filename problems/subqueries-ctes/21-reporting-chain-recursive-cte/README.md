# Full Reporting Chain With a Recursive CTE

**Topic:** Subqueries & CTEs | **Difficulty:** Hard | **Run it online:** [sikhonow.in/sql-practice/reporting-chain-recursive-cte](https://sikhonow.in/sql-practice/reporting-chain-recursive-cte)

## Scenario
A Bengaluru analytics company is moving its analytics org to a new office floor. Facilities needs everyone under the VP Analytics, Priya Raman (emp_id 2), at every level, plus how far down the chain they sit.

## Task
Return name and level for every employee who reports to emp_id 2 directly (level 1) or indirectly (level 2, 3, …). Sort by level, then name.

## Tables
- `employees`: emp_id, name, title, manager_id (NULL for the CEO)

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. A self-join gets one level. You do not know how many levels there are, so you need recursion.
2. The anchor part selects direct reports of emp_id 2 with level 1.
3. The recursive part joins employees to the CTE itself on `e.manager_id = t.emp_id` and adds 1 to the level.

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/reporting-chain-recursive-cte), where you can also run your query in the browser and check it.

## Interview follow-ups
- Add a path column like 'Priya Raman > Harini Subramaniam > Sana Mirza'.
- Count the total team size under every manager in the company.
- How would you protect the query from an infinite loop if the data had a cycle by mistake?
