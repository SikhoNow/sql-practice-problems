# Latest Status of Each Order (Deduplicate History)

**Topic:** Window Functions | **Difficulty:** Medium | **Run it online:** [sikhonow.in/sql-practice/latest-order-status-row-number](https://sikhonow.in/sql-practice/latest-order-status-row-number)

## Scenario
An e-commerce marketplace stores every status change of an order as a new row. Customer support's dashboard needs only the current status of each order, for example to see which orders have a return in progress.

## Task
Return order_id, status and updated_at of the most recent status row for each order. Sort by order_id.

## Tables
- `order_status_log`: order_id, status, updated_at (YYYY-MM-DD HH:MM)

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. Number the rows of each order from newest to oldest.
2. `ROW_NUMBER() OVER (PARTITION BY order_id ORDER BY updated_at DESC)` gives 1 to the latest row.
3. Keep rows where that number is 1, in an outer query.

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/latest-order-status-row-number), where you can also run your query in the browser and check it.

## Interview follow-ups
- How long did each delivered order take from PLACED to DELIVERED?
- Find orders whose latest status is SHIPPED and that were last updated more than 3 days ago.
- Write the same query with a correlated subquery on MAX(updated_at). What happens if two rows have the same timestamp?
