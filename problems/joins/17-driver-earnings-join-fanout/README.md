# Driver Fares and Tips Without Double Counting

**Topic:** Joins | **Difficulty:** Hard | **Run it online:** [sikhonow.in/sql-practice/driver-earnings-join-fanout](https://sikhonow.in/sql-practice/driver-earnings-join-fanout)

## Scenario
A ride-hailing company in Mumbai pays drivers weekly. Fares come from the rides table and tips are logged separately, one row per tip. A driver can have several rides and several tips, and some have neither.

## Task
Return driver_id, name, total_fare and total_tips for every driver. Drivers with no rides or no tips show 0 for that column. Sort by driver_id.

## Tables
- `drivers`: driver_id, name
- `rides`: ride_id, driver_id, fare (rupees)
- `tips`: tip_id, driver_id, amount (rupees)

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. Join drivers to rides and tips at once, without GROUP BY, and count the rows for driver 1. Why are there 6?
2. Aggregate each child table to one row per driver first, then join those summaries.
3. LEFT JOIN the summaries and use COALESCE for drivers with nothing.

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/driver-earnings-join-fanout), where you can also run your query in the browser and check it.

## Interview follow-ups
- Write the same thing with correlated subqueries in the SELECT list instead of CTEs.
- Add the number of rides and tip rate (tips ÷ fares × 100) per driver.
- How would you detect fan-out in a query you did not write? (Compare COUNT(*) before and after the join.)
