# Every Order With Its Customer (LEFT JOIN)

**Topic:** Joins | **Difficulty:** Easy | **Run it online:** [sikhonow.in/sql-practice/orders-with-unknown-customers-left-join](https://sikhonow.in/sql-practice/orders-with-unknown-customers-left-join)

## Scenario
A grocery delivery app moved customer records to a new system and a few did not migrate. Some orders were also placed as guest checkout, with no customer_id. The accounts team needs a full order list for the GST filing, and no order can go missing.

## Task
Return order_id, customer_name and amount for every order. If the customer is not found (or the order has no customer_id), show 'Unknown' as the name. Sort by order_id.

## Tables
- `customers`: customer_id, name, city
- `orders`: order_id, customer_id (may be NULL or point to a missing customer), amount (rupees)

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. The orders table is the one where every row must survive, so it goes on the left.
2. LEFT JOIN keeps unmatched rows from the left table and fills the right table's columns with NULL.
3. `COALESCE(c.name, 'Unknown')` replaces that NULL.

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/orders-with-unknown-customers-left-join), where you can also run your query in the browser and check it.

## Interview follow-ups
- Count how many orders and how much revenue are linked to unknown customers.
- List orders whose customer_id is not NULL but has no match (orphan rows).
- Show total spend per city, putting unmatched orders under 'Unknown city'.
