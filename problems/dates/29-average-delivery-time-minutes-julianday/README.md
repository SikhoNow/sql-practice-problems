# Average Delivery Time in Minutes

**Topic:** Dates | **Difficulty:** Medium | **Run it online:** [sikhonow.in/sql-practice/average-delivery-time-minutes-julianday](https://sikhonow.in/sql-practice/average-delivery-time-minutes-julianday)

## Scenario
A food delivery start-up in Delhi wants to show 'usually delivers in X minutes' on each restaurant card. Some orders were placed just before midnight, and one is still out for delivery (no delivered_at yet).

## Task
Return restaurant, delivered_orders and avg_minutes (average minutes from placed_at to delivered_at for delivered orders, rounded to 1 decimal). Sort by avg_minutes, fastest first.

## Tables
- `food_orders`: order_id, restaurant, placed_at, delivered_at (YYYY-MM-DD HH:MM:SS; NULL if not delivered yet)

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. SQLite stores these as text. You cannot subtract two text timestamps directly.
2. `julianday(ts)` returns days as a decimal number. Multiply a difference of days by 24 × 60 to get minutes.
3. Filter `delivered_at IS NOT NULL` so the in-transit order is not counted.

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/average-delivery-time-minutes-julianday), where you can also run your query in the browser and check it.

## Interview follow-ups
- What share of each restaurant's orders took longer than 40 minutes?
- Average delivery time by hour of the day the order was placed.
- Show the slowest single order per restaurant with its order_id.
