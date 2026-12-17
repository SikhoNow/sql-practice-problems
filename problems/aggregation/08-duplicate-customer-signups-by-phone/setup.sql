-- Duplicate Customer Sign-ups by Phone
-- Problem and online runner: https://sikhonow.in/sql-practice/duplicate-customer-signups-by-phone

CREATE TABLE customers (customer_id INTEGER, name TEXT, phone TEXT, signup_date TEXT);
INSERT INTO customers VALUES
(1, 'Neha Kapoor', '9810000011', '2026-01-04'),
(2, 'Neha K', '9810000011', '2026-03-19'),
(3, 'Rohit Bansal', '9820000022', '2026-02-11'),
(4, 'Asha Pillai', NULL, '2026-02-14'),
(5, 'Mohit Arora', '9830000033', '2026-04-01'),
(6, 'Asha P.', NULL, '2026-05-09'),
(7, 'Rohit B', '9820000022', '2026-06-23'),
(8, 'Rohit Bansal', '9820000022', '2026-07-30'),
(9, 'Gita Menon', '9840000044', '2026-08-02'),
(10, 'Imran Qureshi', NULL, '2026-09-12'),
(11, 'Lata Shetty', '9850000055', '2026-10-15');
