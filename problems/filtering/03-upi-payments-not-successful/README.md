# UPI Payments That Did Not Succeed

**Topic:** Filtering | **Difficulty:** Easy | **Run it online:** [sikhonow.in/sql-practice/upi-payments-not-successful](https://sikhonow.in/sql-practice/upi-payments-not-successful)

## Scenario
A small merchant app logs every UPI collect request. When the bank's callback never arrives, the status stays NULL. Finance wants to follow up on every payment that did not clearly succeed, so nothing is missed in the daily reconciliation.

## Task
Return txn_id, amount and status for every payment whose status is not 'SUCCESS', including payments whose status is missing (NULL). Sort by txn_id.

## Tables
- `upi_payments`: txn_id, payer_vpa, amount (rupees), status (SUCCESS / FAILED / PENDING / NULL), created_at

Create them with [`setup.sql`](setup.sql) (SQLite dialect).

## Hints
<details>
<summary>Show hints</summary>

1. Run `SELECT * FROM upi_payments WHERE status != 'SUCCESS'` and count the rows. Are the NULL ones there?
2. Any comparison with NULL (=, !=, <, >) gives NULL, which WHERE treats as false.
3. Combine two conditions with OR: not SUCCESS, or IS NULL.

</details>

## Solution
Try it yourself first. The answer is in [`solution.sql`](solution.sql).

The step-by-step explanation, the most common wrong answer and why it fails are on the [problem page](https://sikhonow.in/sql-practice/upi-payments-not-successful), where you can also run your query in the browser and check it.

## Interview follow-ups
- Show the total amount stuck in each non-success status, with NULL shown as 'NO CALLBACK'.
- What does `WHERE status NOT IN ('SUCCESS')` return here, and why?
- How would you find payers whose latest payment did not succeed?
