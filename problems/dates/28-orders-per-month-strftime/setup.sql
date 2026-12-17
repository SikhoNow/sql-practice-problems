-- Orders and Revenue per Month
-- Problem and online runner: https://sikhonow.in/sql-practice/orders-per-month-strftime

CREATE TABLE kirana_orders (order_id INTEGER, order_date TEXT, amount INTEGER);
INSERT INTO kirana_orders VALUES
(1, '2025-11-14', 820),
(2, '2025-11-29 19:05', 450),
(3, '2026-08-03', 300),
(4, '2026-08-17 08:40', 1250),
(5, '2026-09-01', 640),
(6, '2026-09-30 21:45', 980),
(7, '2026-09-12', 210),
(8, '2026-10-02', 1500),
(9, '2026-11-05', 720),
(10, '2026-11-05 18:30', 95),
(11, '2026-11-20', 1340),
(12, '2026-11-27', 560);
