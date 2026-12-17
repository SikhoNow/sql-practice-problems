-- Find Diwali Coupon Codes With LIKE: reference solution (SQLite)
-- Explanation: https://sikhonow.in/sql-practice/diwali-coupon-codes-like-escape

SELECT order_id, coupon_code
FROM order_coupons
WHERE coupon_code LIKE 'DIWALI!_%' ESCAPE '!'
ORDER BY order_id;
