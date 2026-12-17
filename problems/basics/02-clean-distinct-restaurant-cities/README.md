# Clean List of Restaurant Cities

**Topic:** Basics | **Difficulty:** Easy | **Run it online:** [sikhonow.in/sql-practice/clean-distinct-restaurant-cities](https://sikhonow.in/sql-practice/clean-distinct-restaurant-cities)

## Scenario
A food delivery start-up imported its restaurant list from three different spreadsheets. The same city is typed as 'Bengaluru', 'bengaluru ' and ' Bengaluru', and one cloud kitchen has no city at all. The ops team needs a clean list of cities to set up delivery zones.

## Task
List every city that has at least one restaurant, exactly once, written in lower case with no leading or trailing spaces. Skip restaurants with no city. Sort the cities alphabetically.

## Tables
- `restaurants`: restaurant_id, name, city (inconsistent case and spaces, sometimes NULL), cuisine

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. `DISTINCT` compares values exactly, so 'Pune' and 'PUNE' count as two different cities.
2. Clean the value first with `LOWER(TRIM(city))`, then apply DISTINCT to the cleaned value.
3. Filter out missing cities with `WHERE city IS NOT NULL` (not `city != NULL`).

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/clean-distinct-restaurant-cities), where you can also run your query in the browser and check it.

## Interview follow-ups
- Count restaurants per cleaned city. Which function goes in GROUP BY?
- How would you permanently fix the data with an UPDATE statement?
- What if some rows say 'Bangalore' and others 'Bengaluru'? How would a mapping table help?
