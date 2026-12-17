# Customers Who Bought Every Staple Item

**Topic:** Subqueries & CTEs | **Difficulty:** Hard | **Run it online:** [sikhonow.in/sql-practice/customers-who-bought-every-staple](https://sikhonow.in/sql-practice/customers-who-bought-every-staple)

## Scenario
A kirana store in Nagpur is launching a monthly ration subscription. The first people to call are customers who already buy every staple the shop stocks (atta, rice, dal and sugar), because they would save the most.

## Task
Return customer_name for every customer who has bought each product in the 'Staples' category at least once. Sort by customer_name.

## Tables
- `products`: product_id, name, category
- `purchases`: purchase_id, customer_name, product_id (one row per purchase; repeats are common)

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. Rephrase: a customer qualifies if the number of different staples they bought equals the number of staples that exist.
2. Count staples with a subquery or CTE: `SELECT COUNT(*) FROM products WHERE category = 'Staples'`.
3. Repeat purchases matter. Use `COUNT(DISTINCT product_id)`, not `COUNT(*)`.

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/customers-who-bought-every-staple), where you can also run your query in the browser and check it.

## Interview follow-ups
- Write the double NOT EXISTS version and confirm it gives the same answer.
- For each customer, list the staples they have NOT bought yet.
- Find customers who bought exactly the staples and nothing else.
