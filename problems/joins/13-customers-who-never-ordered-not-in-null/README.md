# Customers Who Never Ordered (NOT IN Trap)

**Topic:** Joins | **Difficulty:** Medium | **Run it online:** [sikhonow.in/sql-practice/customers-who-never-ordered-not-in-null](https://sikhonow.in/sql-practice/customers-who-never-ordered-not-in-null)

## Scenario
A food delivery app wants to send a 'your first order is on us' push notification to people who installed the app and signed up but never ordered. Guest checkouts are stored with a NULL customer_id.

## Task
Return customer_id and name of customers who have never placed an order. Sort by customer_id.

## Tables
- `customers`: customer_id, name, city
- `orders`: order_id, customer_id (NULL for guest checkout), restaurant, amount

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. Try `WHERE customer_id NOT IN (SELECT customer_id FROM orders)` and look at the result. Is it what you expected?
2. A LEFT JOIN from customers to orders gives NULL order columns for customers with no orders.
3. `NOT EXISTS` with a correlated subquery is the other safe pattern.

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/customers-who-never-ordered-not-in-null), where you can also run your query in the browser and check it.

## Interview follow-ups
- Find customers who ordered from Dosa Plaza but never from Rolls Mania.
- Rewrite the query with NOT EXISTS and with EXCEPT.
- Find restaurants in the orders table that have no orders from registered customers.
