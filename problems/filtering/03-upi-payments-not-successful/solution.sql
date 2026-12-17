-- UPI Payments That Did Not Succeed: reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/upi-payments-not-successful

SELECT txn_id, amount, status
FROM upi_payments
WHERE status != 'SUCCESS' OR status IS NULL
ORDER BY txn_id;
