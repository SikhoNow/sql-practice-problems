-- Latest Status of Each Order (Deduplicate History)
-- Problem and online runner: https://sikhonow.in/sql-practice/latest-order-status-row-number

CREATE TABLE order_status_log (order_id INTEGER, status TEXT, updated_at TEXT);
INSERT INTO order_status_log VALUES
(9001, 'PLACED', '2026-11-20 10:00'),
(9001, 'SHIPPED', '2026-11-21 09:30'),
(9001, 'DELIVERED', '2026-11-23 14:10'),
(9002, 'PLACED', '2026-11-21 11:00'),
(9002, 'CANCELLED', '2026-11-21 11:20'),
(9003, 'PLACED', '2026-11-22 08:15'),
(9003, 'SHIPPED', '2026-11-23 18:00'),
(9003, 'RETURN_REQUESTED', '2026-11-26 12:05'),
(9004, 'PLACED', '2026-11-25 19:45'),
(9005, 'PLACED', '2026-11-24 13:00'),
(9005, 'SHIPPED', '2026-11-25 10:00'),
(9005, 'DELIVERED', '2026-11-27 16:30'),
(9005, 'RETURN_REQUESTED', '2026-11-28 09:00'),
(9005, 'REFUNDED', '2026-11-28 17:40');
