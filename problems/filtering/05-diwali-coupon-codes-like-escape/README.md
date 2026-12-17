# Find Diwali Coupon Codes With LIKE

**Topic:** Filtering | **Difficulty:** Easy | **Run it online:** [sikhonow.in/sql-practice/diwali-coupon-codes-like-escape](https://sikhonow.in/sql-practice/diwali-coupon-codes-like-escape)

## Scenario
An e-commerce brand ran a Diwali campaign where every coupon code starts with 'DIWALI_' (with an underscore). Last year's codes looked like 'DIWALI2025', and a few other promos happen to contain the word too. Marketing wants to know which orders used this year's codes.

## Task
Return order_id and coupon_code for orders whose coupon code starts with exactly 'DIWALI_' (the underscore is part of the code). Sort by order_id.

## Tables
- `order_coupons`: order_id, coupon_code (NULL if no coupon), discount (rupees)

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. In LIKE, `%` means any number of characters and `_` means exactly one character, any character.
2. Try `LIKE 'DIWALI_%'` and look at which rows come back. Is DIWALI2025 there?
3. Use `ESCAPE` to make the underscore literal, or compare the first 7 characters with `SUBSTR`.

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/diwali-coupon-codes-like-escape), where you can also run your query in the browser and check it.

## Interview follow-ups
- Total discount given per Diwali code, highest first.
- In SQLite, LIKE is case-insensitive for English letters. How would you match case-sensitively? (Look up GLOB.)
- Find codes that contain DIWALI anywhere but do not start with it.
