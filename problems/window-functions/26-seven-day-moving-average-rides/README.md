# 7-Day Moving Average With Missing Days

**Topic:** Window Functions | **Difficulty:** Hard | **Run it online:** [sikhonow.in/sql-practice/seven-day-moving-average-rides](https://sikhonow.in/sql-practice/seven-day-moving-average-rides)

## Scenario
A ride-hailing app's Hyderabad dashboard shows a 7-day moving average of daily rides to smooth out weekday swings. The logging job failed on a few days in November, so those dates have no row at all.

## Task
For each ride_date return ride_date, rides and avg_7d: the average of rides over the 7 calendar days ending on that date (only days that have data count), rounded to 1 decimal. Sort by ride_date.

## Tables
- `daily_rides`: ride_date (YYYY-MM-DD; some days missing), city, rides

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. `ROWS BETWEEN 6 PRECEDING AND CURRENT ROW` means 7 rows, not 7 days. With gaps, 7 rows can cover 9 or 10 days.
2. A RANGE frame measures distance in the ORDER BY value. Order by a number of days, like `julianday(ride_date)`.
3. `RANGE BETWEEN 6 PRECEDING AND CURRENT ROW` on julianday covers the current date and the 6 days before it.

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/seven-day-moving-average-rides), where you can also run your query in the browser and check it.

## Interview follow-ups
- Return avg_7d only when at least 5 of the 7 days have data, otherwise NULL.
- Alternatively, build a calendar spine and treat missing days as 0 rides. When is that the right choice?
- Compute the 7-day moving average per city when the table holds several cities.
