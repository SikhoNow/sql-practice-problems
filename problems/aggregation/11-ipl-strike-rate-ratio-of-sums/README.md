# IPL Season Strike Rate (Ratio of Sums)

**Topic:** Aggregation | **Difficulty:** Medium | **Run it online:** [sikhonow.in/sql-practice/ipl-strike-rate-ratio-of-sums](https://sikhonow.in/sql-practice/ipl-strike-rate-ratio-of-sums)

## Scenario
A fantasy-cricket content team writes a weekly piece on the most explosive batters of the 2025 season. Each row of the table is one batter's innings in one match. A batter who did not face a ball has balls = 0. Names are fictional.

## Task
For season 2025 only, return batter, total_runs, total_balls and strike_rate (total runs × 100 ÷ total balls, rounded to 2 decimals) for batters who faced at least 30 balls in total. Sort by strike_rate highest first, then batter name A–Z.

## Tables
- `batting`: match_id, season, batter, runs, balls (0 if the batter did not face a ball)

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. Filter the season with WHERE before grouping, and the 30-ball minimum with HAVING after grouping.
2. Strike rate over a season is SUM(runs) × 100 ÷ SUM(balls), not the average of each match's strike rate.
3. Use `100.0` so the division is not integer division.

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/ipl-strike-rate-ratio-of-sums), where you can also run your query in the browser and check it.

## Interview follow-ups
- Add a batting average: runs ÷ number of dismissals (you would need an is_out column).
- Use NULLIF(SUM(balls), 0) to make the query safe for batters with zero balls.
- Rank batters by strike rate within each season using a window function.
