-- UPI Success Rate by Bank: reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/upi-success-rate-by-bank

SELECT payer_bank,
       COUNT(*) AS total_txns,
       SUM(CASE WHEN status = 'SUCCESS' THEN 1 ELSE 0 END) AS successful_txns,
       ROUND(100.0 * SUM(CASE WHEN status = 'SUCCESS' THEN 1 ELSE 0 END) / COUNT(*), 1) AS success_rate_pct
FROM upi_txns
GROUP BY payer_bank
ORDER BY success_rate_pct;
