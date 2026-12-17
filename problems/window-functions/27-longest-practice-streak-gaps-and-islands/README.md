# Longest Daily Practice Streak (Gaps and Islands)

**Topic:** Window Functions | **Difficulty:** Hard | **Run it online:** [sikhonow.in/sql-practice/longest-practice-streak-gaps-and-islands](https://sikhonow.in/sql-practice/longest-practice-streak-gaps-and-islands)

## Scenario
A learning app logs a row every time a student finishes a practice session. Some students practise twice in one day. The app wants to show each student their best streak of consecutive days, like a fitness app does.

## Task
For each student return student, streak_days, streak_start and streak_end for their longest run of consecutive practice days. If two streaks are equally long, show the earlier one. Sort by streak_days highest first, then student.

## Tables
- `practice_log`: student, practice_date (YYYY-MM-DD; a student can have two rows on the same day)

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. Remove same-day duplicates first: one row per student per day.
2. For consecutive dates, the date minus its row number (within the student) is constant. That constant labels each streak.
3. Group by student and that label to get each streak's length, then pick the best one per student with ROW_NUMBER.

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/longest-practice-streak-gaps-and-islands), where you can also run your query in the browser and check it.

## Interview follow-ups
- Show each student's current streak as of 2026-11-12 (it must end on that date or the day before).
- List every streak of 3 or more days, not just the longest.
- Solve the same problem with LAG: flag a new streak when the previous date is not exactly one day earlier, then use a running SUM of the flags.
