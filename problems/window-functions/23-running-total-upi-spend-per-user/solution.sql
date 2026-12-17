-- Running Total of UPI Spend per User: reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/running-total-upi-spend-per-user

SELECT txn_id, user_name, txn_date, amount,
       SUM(amount) OVER (
         PARTITION BY user_name
         ORDER BY txn_date, txn_id
       ) AS running_total
FROM upi_spend
ORDER BY user_name, txn_date, txn_id;
