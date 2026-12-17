# UPI Success Rate by Bank

**Topic:** Aggregation | **Difficulty:** Medium | **Run it online:** [sikhonow.in/sql-practice/upi-success-rate-by-bank](https://sikhonow.in/sql-practice/upi-success-rate-by-bank)

## Scenario
A payments team noticed more customer complaints on some banks. Before escalating to the bank, they want the UPI success rate for each payer bank from today's sample of transactions. Pending transactions count as not successful.

## Task
For each payer_bank return payer_bank, total_txns, successful_txns and success_rate_pct (successful ÷ total × 100, rounded to 1 decimal). Sort by success_rate_pct ascending (worst bank first).

## Tables
- `upi_txns`: txn_id, payer_bank, status (SUCCESS / FAILED / PENDING), amount (rupees)

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. `SUM(CASE WHEN status = 'SUCCESS' THEN 1 ELSE 0 END)` counts successes inside each group.
2. In SQLite (and PostgreSQL, SQL Server) integer ÷ integer is integer division: 3 / 5 = 0.
3. Multiply by `100.0` (a decimal) before dividing.

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/upi-success-rate-by-bank), where you can also run your query in the browser and check it.

## Interview follow-ups
- Compute the success rate by value: successful amount ÷ total amount.
- Show only banks with at least 3 transactions.
- Pivot the result: one column each for SUCCESS, FAILED and PENDING counts.
