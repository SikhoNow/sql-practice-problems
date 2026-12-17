# Top 2 CGPAs per Branch (Ties Included)

**Topic:** Window Functions | **Difficulty:** Medium | **Run it online:** [sikhonow.in/sql-practice/top-2-cgpa-per-branch-dense-rank](https://sikhonow.in/sql-practice/top-2-cgpa-per-branch-dense-rank)

## Scenario
An engineering college in Coimbatore gives merit certificates to students with the two highest CGPAs in each branch. If students tie, they all get one. One student's result is withheld, so their CGPA is NULL.

## Task
Return branch, name, cgpa and rnk for students whose CGPA is among the two highest distinct CGPAs in their branch. Sort by branch, rnk, then name.

## Tables
- `semester_results`: roll_no, name, branch, cgpa (NULL if the result is withheld)

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. `PARTITION BY branch` restarts the ranking for each branch.
2. ROW_NUMBER gives tied students different numbers. RANK skips numbers after a tie. DENSE_RANK does neither.
3. You cannot filter on a window function in WHERE. Wrap it in a CTE or subquery first.

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/top-2-cgpa-per-branch-dense-rank), where you can also run your query in the browser and check it.

## Interview follow-ups
- What changes if the rule is 'top 2 students' using RANK instead of DENSE_RANK?
- Show each student's gap to the branch topper using MAX() OVER (PARTITION BY branch).
- Find the branch with the highest average CGPA among its top 2 levels.
