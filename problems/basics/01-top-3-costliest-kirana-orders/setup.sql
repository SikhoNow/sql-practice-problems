-- Top 3 Costliest Kirana Orders
-- Problem and online runner: https://sikhonow.in/sql-practice/top-3-costliest-kirana-orders

CREATE TABLE kirana_orders (order_id INTEGER, customer_name TEXT, order_date TEXT, amount INTEGER, payment_mode TEXT);
INSERT INTO kirana_orders VALUES
(101, 'Ramesh Verma', '2026-11-02', 640, 'UPI'),
(102, 'Sunita Joshi', '2026-11-02', 1850, 'Cash'),
(103, 'Imran Shaikh', '2026-11-03', NULL, 'UPI'),
(104, 'Kavita Patil', '2026-11-04', 2420, 'UPI'),
(105, 'Ramesh Verma', '2026-11-05', 310, 'Cash'),
(106, 'Deepak Yadav', '2026-11-06', 1850, 'UPI'),
(107, 'Anjali Mehta', '2026-11-07', 975, 'Card'),
(108, 'Sunita Joshi', '2026-11-08', 3100, 'UPI'),
(109, 'Farhan Ali', '2026-11-09', 120, 'Cash'),
(110, 'Kavita Patil', '2026-11-10', 1500, 'UPI');
