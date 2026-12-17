-- Find Diwali Coupon Codes With LIKE
-- Problem and online runner: https://sikhonow.in/sql-practice/diwali-coupon-codes-like-escape

CREATE TABLE order_coupons (order_id INTEGER, coupon_code TEXT, discount INTEGER);
INSERT INTO order_coupons VALUES
(5001, 'DIWALI_FLAT100', 100),
(5002, 'NEWUSER50', 50),
(5003, 'DIWALI2025', 150),
(5004, 'DIWALI_20', 80),
(5005, NULL, 0),
(5006, 'DIWALIX', 60),
(5007, 'DIWALI_FLAT100', 100),
(5008, 'FESTIVE_DIWALI', 120),
(5009, 'DIWALI_BANK10', 45),
(5010, 'DIWAL_TYPO', 0);
