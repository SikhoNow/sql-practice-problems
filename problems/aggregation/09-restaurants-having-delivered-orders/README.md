# Slow Restaurants: WHERE vs HAVING

**Topic:** Aggregation | **Difficulty:** Medium | **Run it online:** [sikhonow.in/sql-practice/restaurants-having-delivered-orders](https://sikhonow.in/sql-practice/restaurants-having-delivered-orders)

## Scenario
A food delivery app in Hyderabad wants to nudge slow restaurants to prepare food faster. To be fair, it only judges restaurants with enough completed orders. Cancelled orders have no delivery time and must not count.

## Task
Return restaurant, delivered_orders and avg_minutes (average delivery_minutes of delivered orders, rounded to 1 decimal) for restaurants with at least 3 delivered orders and an average above 35 minutes. Sort by avg_minutes, highest first.

## Tables
- `food_orders`: order_id, restaurant, status (DELIVERED / CANCELLED), delivery_minutes (NULL when cancelled)

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. Remove cancelled orders before grouping. That is a row-level filter, so it goes in WHERE.
2. Conditions on COUNT or AVG are group-level filters, so they go in HAVING.
3. Biryani Blues has 3 orders but only 2 were delivered. It should not qualify.

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/restaurants-having-delivered-orders), where you can also run your query in the browser and check it.

## Interview follow-ups
- Show each restaurant's cancellation rate alongside the average delivery time.
- Can you write the same filter using only HAVING and conditional aggregation (SUM(CASE ...))?
- Why does `WHERE AVG(delivery_minutes) > 35` give an error?
