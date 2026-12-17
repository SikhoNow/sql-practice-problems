# Duplicate Customer Sign-ups by Phone

**Topic:** Aggregation | **Difficulty:** Easy | **Run it online:** [sikhonow.in/sql-practice/duplicate-customer-signups-by-phone](https://sikhonow.in/sql-practice/duplicate-customer-signups-by-phone)

## Scenario
An online store gives a ₹100 first-order discount. The growth team suspects some people sign up again with the same phone number to reuse it. Several customers never added a phone number. (All numbers here are made up.)

## Task
Return phone, accounts (how many customer accounts share it) and first_customer_id (the smallest customer_id) for every phone number used by more than one account. Ignore missing phone numbers. Sort by phone.

## Tables
- `customers`: customer_id, name, phone (NULL if not given), signup_date

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. Group by the column that should be unique, then keep groups with more than one row.
2. GROUP BY puts all NULLs into one group. Is that group really a duplicate?
3. `MIN(customer_id)` gives the original account in each group.

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/duplicate-customer-signups-by-phone), where you can also run your query in the browser and check it.

## Interview follow-ups
- List the duplicate accounts themselves (not just the phone numbers), excluding the first one.
- Write a DELETE that keeps only the smallest customer_id per phone.
- Phones are sometimes stored with +91 or spaces. How would you normalise them before grouping?
