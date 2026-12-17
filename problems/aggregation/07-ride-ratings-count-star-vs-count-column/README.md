# Rated Rides per City: COUNT(*) vs COUNT(column)

**Topic:** Aggregation | **Difficulty:** Easy | **Run it online:** [sikhonow.in/sql-practice/ride-ratings-count-star-vs-count-column](https://sikhonow.in/sql-practice/ride-ratings-count-star-vs-count-column)

## Scenario
A ride-hailing app asks riders to rate the trip, but many skip it, so rating is often NULL. The city managers' weekly review needs three numbers per city: how many rides, how many got a rating, and the average rating among rides that were rated.

## Task
For each city return city, total_rides, rated_rides and avg_rating (average of the ratings given, rounded to 2 decimals). Sort by city.

## Tables
- `rides`: ride_id, city, fare (rupees), rating (1–5, NULL if the rider skipped)

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. `COUNT(*)` counts rows. `COUNT(rating)` counts only rows where rating is not NULL.
2. `AVG(rating)` already ignores NULLs, which is what you want here.
3. What should Kolkata show for the average when nobody rated?

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/ride-ratings-count-star-vs-count-column), where you can also run your query in the browser and check it.

## Interview follow-ups
- Add rating_rate: the percentage of rides that received a rating.
- Show only cities where at least 3 rides were rated.
- If the business wants to treat a skipped rating as 3 stars, how would you write that? (COALESCE.)
