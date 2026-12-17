-- UPI Payments That Did Not Succeed
-- Problem and online runner: https://sikhonow.in/sql-practice/upi-payments-not-successful

CREATE TABLE upi_payments (txn_id TEXT, payer_vpa TEXT, amount INTEGER, status TEXT, created_at TEXT);
INSERT INTO upi_payments VALUES
('TXN1001', 'ravi@okaxis', 250, 'SUCCESS', '2026-11-20 09:12'),
('TXN1002', 'meena@ybl', 1200, 'FAILED', '2026-11-20 09:40'),
('TXN1003', 'arjun@paytm', 75, 'SUCCESS', '2026-11-20 10:05'),
('TXN1004', 'farah@okicici', 3000, NULL, '2026-11-20 10:31'),
('TXN1005', 'ravi@okaxis', 499, 'PENDING', '2026-11-20 11:02'),
('TXN1006', 'kiran@ybl', 150, 'SUCCESS', '2026-11-20 11:15'),
('TXN1007', 'meena@ybl', 1200, 'SUCCESS', '2026-11-20 11:16'),
('TXN1008', 'sanjay@oksbi', 820, NULL, '2026-11-20 12:44'),
('TXN1009', 'arjun@paytm', 60, 'FAILED', '2026-11-20 13:20'),
('TXN1010', 'kiran@ybl', 2200, 'SUCCESS', '2026-11-20 14:01');
