-- Running Total of UPI Spend per User
-- Problem and online runner: https://sikhonow.in/sql-practice/running-total-upi-spend-per-user

CREATE TABLE upi_spend (txn_id INTEGER, user_name TEXT, txn_date TEXT, amount INTEGER);
INSERT INTO upi_spend VALUES
(1, 'Anu', '2026-11-01', 120),
(2, 'Bala', '2026-11-01', 560),
(3, 'Anu', '2026-11-02', 80),
(4, 'Anu', '2026-11-02', 300),
(5, 'Chirag', '2026-11-03', 999),
(6, 'Bala', '2026-11-04', 45),
(7, 'Anu', '2026-11-05', 60),
(8, 'Chirag', '2026-11-05', 150),
(9, 'Bala', '2026-11-06', 1200),
(10, 'Chirag', '2026-11-07', 75),
(11, 'Anu', '2026-11-08', 210);
