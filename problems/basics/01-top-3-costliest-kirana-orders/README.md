# Top 3 Costliest Kirana Orders

**Topic:** Basics | **Difficulty:** Easy | **Run it online:** [sikhonow.in/sql-practice/top-3-costliest-kirana-orders](https://sikhonow.in/sql-practice/top-3-costliest-kirana-orders)

## Scenario
Sharma General Store in Indore takes orders on WhatsApp and records each one in a small table. One order was cancelled before it was billed, so its amount is missing. The owner wants to call the three biggest customers of the month and offer them a thank-you discount.

## Task
Return order_id, customer_name and amount for the 3 most expensive orders, sorted by amount from highest to lowest. If two orders have the same amount, the one with the smaller order_id comes first.

## Tables
- `kirana_orders`: order_id, customer_name, order_date (YYYY-MM-DD), amount (rupees, NULL if never billed), payment_mode

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. `ORDER BY` sorts ascending by default. You need the biggest first.
2. Two orders are tied at ₹1,850. Add a second sort column so the result is always the same.
3. `LIMIT 3` keeps only the first three rows after sorting.

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/top-3-costliest-kirana-orders), where you can also run your query in the browser and check it.

## Interview follow-ups
- Return the top 3 customers by total spend instead of the top 3 single orders.
- How would you include every order tied with the 3rd-highest amount, even if that makes 4 rows?
- In PostgreSQL NULLs sort the other way. How do NULLS FIRST / NULLS LAST change this query?
