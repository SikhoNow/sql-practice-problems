-- Average Delivery Time in Minutes
-- Problem and online runner: https://sikhonow.in/sql-practice/average-delivery-time-minutes-julianday

CREATE TABLE food_orders (order_id INTEGER, restaurant TEXT, placed_at TEXT, delivered_at TEXT);
INSERT INTO food_orders VALUES
(1, 'Rolls Mania', '2026-11-20 12:05:00', '2026-11-20 12:31:00'),
(2, 'Rolls Mania', '2026-11-20 20:40:00', '2026-11-20 21:12:00'),
(3, 'Rolls Mania', '2026-11-21 13:00:00', NULL),
(4, 'Biryani Blues', '2026-11-20 23:45:00', '2026-11-21 00:35:00'),
(5, 'Biryani Blues', '2026-11-21 19:30:00', '2026-11-21 20:12:00'),
(6, 'Biryani Blues', '2026-11-22 21:00:00', '2026-11-22 21:40:00'),
(7, 'Dosa Plaza', '2026-11-21 08:10:00', '2026-11-21 08:38:00'),
(8, 'Dosa Plaza', '2026-11-22 09:15:00', '2026-11-22 09:36:00'),
(9, 'Dosa Plaza', '2026-11-23 08:50:00', '2026-11-23 09:25:00');
