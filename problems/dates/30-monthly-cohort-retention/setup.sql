-- Monthly Cohort Retention (Next-Month Repeat Rate)
-- Problem and online runner: https://sikhonow.in/sql-practice/monthly-cohort-retention

CREATE TABLE orders (order_id INTEGER, customer_id INTEGER, order_date TEXT);
INSERT INTO orders VALUES
(1, 1, '2025-10-03'), (2, 1, '2025-11-12'), (3, 1, '2025-11-25'),
(4, 2, '2025-10-15'), (5, 2, '2025-12-01'),
(6, 3, '2025-10-28'), (7, 3, '2025-11-02'),
(8, 4, '2025-11-05'), (9, 4, '2025-12-19'),
(10, 5, '2025-11-20'),
(11, 6, '2025-11-30'), (12, 6, '2026-01-04'),
(13, 7, '2025-12-10'), (14, 7, '2026-01-15'), (15, 7, '2026-01-20'),
(16, 8, '2025-12-24'), (17, 8, '2026-02-02'),
(18, 9, '2026-01-06'), (19, 9, '2026-02-14'),
(20, 10, '2026-01-18');
