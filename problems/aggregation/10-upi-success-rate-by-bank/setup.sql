-- UPI Success Rate by Bank
-- Problem and online runner: https://sikhonow.in/sql-practice/upi-success-rate-by-bank

CREATE TABLE upi_txns (txn_id INTEGER, payer_bank TEXT, status TEXT, amount INTEGER);
INSERT INTO upi_txns VALUES
(1, 'SBI', 'SUCCESS', 500),
(2, 'SBI', 'FAILED', 1200),
(3, 'SBI', 'SUCCESS', 90),
(4, 'SBI', 'SUCCESS', 2400),
(5, 'SBI', 'FAILED', 300),
(6, 'HDFC', 'SUCCESS', 150),
(7, 'HDFC', 'SUCCESS', 780),
(8, 'HDFC', 'SUCCESS', 60),
(9, 'HDFC', 'SUCCESS', 1999),
(10, 'ICICI', 'SUCCESS', 450),
(11, 'ICICI', 'PENDING', 800),
(12, 'ICICI', 'SUCCESS', 120),
(13, 'Axis', 'FAILED', 5000),
(14, 'Axis', 'SUCCESS', 350);
