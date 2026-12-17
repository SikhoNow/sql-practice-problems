# Deliveries Slower Than Their City Average

**Topic:** Subqueries & CTEs | **Difficulty:** Medium | **Run it online:** [sikhonow.in/sql-practice/slower-than-city-average-correlated-subquery](https://sikhonow.in/sql-practice/slower-than-city-average-correlated-subquery)

## Scenario
A food delivery app compares delivery times within each city, because Mumbai traffic and Chennai traffic are not the same thing. One Mumbai order was never delivered and has no time recorded.

## Task
Return order_id, city and delivery_minutes for every order that took longer than the average delivery time of its own city. Sort by order_id.

## Tables
- `deliveries`: order_id, city, restaurant, delivery_minutes (NULL if not delivered)

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. For each row you need a number that depends on that row's city. A subquery that refers to the outer row does that.
2. Inside the subquery, filter `WHERE d2.city = d.city`.
3. AVG ignores NULL, and `NULL > anything` is never true, so the undelivered order drops out on its own.

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/slower-than-city-average-correlated-subquery), where you can also run your query in the browser and check it.

## Interview follow-ups
- Show each order's city average and the difference in minutes next to it.
- Rewrite it with a window function instead of a subquery.
- Find restaurants where more than half their orders are slower than the city average.
