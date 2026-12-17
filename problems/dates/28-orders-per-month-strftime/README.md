# Orders and Revenue per Month

**Topic:** Dates | **Difficulty:** Easy | **Run it online:** [sikhonow.in/sql-practice/orders-per-month-strftime](https://sikhonow.in/sql-practice/orders-per-month-strftime)

## Scenario
A kirana store started taking online orders in November 2025 and wants a simple monthly trend for its bank loan application. Some order dates were saved with a time and some without.

## Task
Return month (YYYY-MM), orders and revenue (sum of amount) for each month that has orders. Sort by month, oldest first.

## Tables
- `kirana_orders`: order_id, order_date (YYYY-MM-DD, sometimes with HH:MM), amount (rupees)

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. SQLite has no MONTH() function. `strftime('%Y-%m', order_date)` returns text like '2026-09'.
2. Group by the month expression, not the raw date.
3. Grouping by month number alone would mix November 2025 with November 2026.

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/orders-per-month-strftime), where you can also run your query in the browser and check it.

## Interview follow-ups
- Show months with no orders as 0 (between 2025-11 and 2026-11).
- Revenue by day of the week using strftime('%w').
- Average order value per month, rounded to 2 decimals.
