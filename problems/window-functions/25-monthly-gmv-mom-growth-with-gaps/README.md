# Month-over-Month GMV Growth With Missing Months

**Topic:** Window Functions | **Difficulty:** Hard | **Run it online:** [sikhonow.in/sql-practice/monthly-gmv-mom-growth-with-gaps](https://sikhonow.in/sql-practice/monthly-gmv-mom-growth-with-gaps)

## Scenario
Tiffin Express, a cloud kitchen in Pune, closed for renovation in April 2026 and took no orders that month. The founder's investor update needs a month-by-month GMV table for January to June with growth versus the previous month.

## Task
Return month (YYYY-MM), gmv, prev_gmv and pct_change for every month from 2026-01 to 2026-06. Months with no orders show gmv 0. pct_change = (gmv − prev_gmv) ÷ prev_gmv × 100, rounded to 1 decimal, and NULL when prev_gmv is 0 or missing. Sort by month.

## Tables
- `food_orders`: order_id, order_date (YYYY-MM-DD), amount (rupees)

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. GROUP BY month gives 5 rows. April is missing, so LAG would compare May with March.
2. Build a list of all six months first with `WITH RECURSIVE` and `date(m || '-01', '+1 month')`, then LEFT JOIN the monthly totals.
3. `NULLIF(prev, 0)` turns a zero denominator into NULL, which makes the division return NULL instead of failing.

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/monthly-gmv-mom-growth-with-gaps), where you can also run your query in the browser and check it.

## Interview follow-ups
- Add a 3-month moving average of GMV.
- Compute year-over-year growth with LAG(gmv, 12) on two years of data.
- Generate the month list without recursion if your database has generate_series (PostgreSQL).
