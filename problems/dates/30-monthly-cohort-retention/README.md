# Monthly Cohort Retention (Next-Month Repeat Rate)

**Topic:** Dates | **Difficulty:** Hard | **Run it online:** [sikhonow.in/sql-practice/monthly-cohort-retention](https://sikhonow.in/sql-practice/monthly-cohort-retention)

## Scenario
A D2C snacks brand wants to know whether new customers come back. The standard view is a cohort table: customers grouped by the month of their first order, and how many of them ordered again in the following calendar month. Some customers order several times in a month.

## Task
Return cohort (YYYY-MM of the customer's first order), cohort_size, retained (customers in the cohort who ordered again in the next calendar month) and retention_pct (rounded to 1 decimal). Sort by cohort.

## Tables
- `orders`: order_id, customer_id, order_date (YYYY-MM-DD)

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. Step 1: each customer's cohort is the month of MIN(order_date).
2. Step 2: the next month is `strftime('%Y-%m', cohort || '-01', '+1 month')`. This handles December to January correctly.
3. Step 3: a customer who ordered twice next month must still count once. Use DISTINCT or EXISTS.

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/monthly-cohort-retention), where you can also run your query in the browser and check it.

## Interview follow-ups
- Extend it to month 1, month 2 and month 3 retention in separate columns.
- Define retention as 'ordered again within 30 days of the first order' instead of the next calendar month.
- Compute the average number of orders per customer in each cohort's first 60 days.
