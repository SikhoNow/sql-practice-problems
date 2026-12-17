-- Duplicate Customer Sign-ups by Phone: reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/duplicate-customer-signups-by-phone

SELECT phone,
       COUNT(*) AS accounts,
       MIN(customer_id) AS first_customer_id
FROM customers
WHERE phone IS NOT NULL
GROUP BY phone
HAVING COUNT(*) > 1
ORDER BY phone;
