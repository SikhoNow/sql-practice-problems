-- Month-over-Month GMV Growth With Missing Months
-- Problem and online runner: https://sikhonow.in/sql-practice/monthly-gmv-mom-growth-with-gaps

CREATE TABLE food_orders (order_id INTEGER, order_date TEXT, amount INTEGER);
INSERT INTO food_orders VALUES
(1, '2026-01-05', 450),
(2, '2026-01-14', 620),
(3, '2026-01-28', 380),
(4, '2026-02-03', 700),
(5, '2026-02-19', 900),
(6, '2026-03-02', 1100),
(7, '2026-03-15', 540),
(8, '2026-03-30', 760),
(9, '2026-05-06', 820),
(10, '2026-05-22', 410),
(11, '2026-06-01', 990),
(12, '2026-06-12', 1310),
(13, '2026-06-27', 600);
