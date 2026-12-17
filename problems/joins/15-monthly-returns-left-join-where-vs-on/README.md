# November Returns per Product: ON vs WHERE

**Topic:** Joins | **Difficulty:** Medium | **Run it online:** [sikhonow.in/sql-practice/monthly-returns-left-join-where-vs-on](https://sikhonow.in/sql-practice/monthly-returns-left-join-where-vs-on)

## Scenario
An Indian D2C fashion and lifestyle brand reviews returns every month. The category team wants every product listed with its November 2026 return count, including products that had no returns, so they can compare.

## Task
Return product_id, name and nov_returns (number of returns with a return_date in November 2026) for every product. Products with no November returns must show 0. Sort by product_id.

## Tables
- `products`: product_id, name, category
- `returns`: return_id, product_id, return_date (YYYY-MM-DD), reason

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. Start with products LEFT JOIN returns, then count `r.return_id`.
2. If you filter return_date in WHERE, what happens to products whose only returns were in October?
3. Move the date condition into the ON clause.

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/monthly-returns-left-join-where-vs-on), where you can also run your query in the browser and check it.

## Interview follow-ups
- Show the return rate per product if you also had an orders table.
- Count November returns by reason, including reasons with zero returns this month.
- Rewrite the query with a subquery that pre-filters November returns.
