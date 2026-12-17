# Running Total of UPI Spend per User

**Topic:** Window Functions | **Difficulty:** Medium | **Run it online:** [sikhonow.in/sql-practice/running-total-upi-spend-per-user](https://sikhonow.in/sql-practice/running-total-upi-spend-per-user)

## Scenario
A budgeting app shows users how their monthly UPI spending builds up over time and warns them when they cross a limit. Some users make two payments on the same day.

## Task
Return txn_id, user_name, txn_date, amount and running_total (each user's cumulative spend up to and including that transaction, in date order with txn_id breaking same-day ties). Sort by user_name, txn_date, txn_id.

## Tables
- `upi_spend`: txn_id, user_name, txn_date (YYYY-MM-DD), amount (rupees)

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. `SUM(amount) OVER (...)` adds up amounts without collapsing rows like GROUP BY does.
2. `PARTITION BY user_name` restarts the total for each user.
3. Order the window by txn_date and txn_id so two payments on the same day get different running totals.

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/running-total-upi-spend-per-user), where you can also run your query in the browser and check it.

## Interview follow-ups
- Flag the first transaction where each user's running total crosses ₹1,000.
- Show each transaction's share of that user's total monthly spend.
- Rewrite the window with an explicit frame: ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW.
