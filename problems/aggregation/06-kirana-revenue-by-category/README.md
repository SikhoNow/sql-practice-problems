# Kirana Revenue by Category

**Topic:** Aggregation | **Difficulty:** Easy | **Run it online:** [sikhonow.in/sql-practice/kirana-revenue-by-category](https://sikhonow.in/sql-practice/kirana-revenue-by-category)

## Scenario
A kirana store in Lucknow wants to know which shelf earns the most so it can decide what to restock first before the wedding season. Each row is one line on a bill: an item, its category, unit price and quantity.

## Task
Return each category and its total revenue (unit_price × qty) as revenue, sorted by revenue from highest to lowest.

## Tables
- `kirana_order_items`: order_id, item_name, category, unit_price (rupees), qty

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. Revenue for one line is `unit_price * qty`. Multiply first, then add up.
2. `GROUP BY category` gives one row per category.
3. Sort by the aggregated value: `ORDER BY revenue DESC`.

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/kirana-revenue-by-category), where you can also run your query in the browser and check it.

## Interview follow-ups
- Add the number of distinct orders that included each category.
- Show each category's share of total revenue as a percentage.
- Which single item earned the most revenue?
