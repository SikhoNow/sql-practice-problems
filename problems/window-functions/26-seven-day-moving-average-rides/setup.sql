-- 7-Day Moving Average With Missing Days
-- Problem and online runner: https://sikhonow.in/sql-practice/seven-day-moving-average-rides

CREATE TABLE daily_rides (ride_date TEXT, city TEXT, rides INTEGER);
INSERT INTO daily_rides VALUES
('2026-11-01', 'Hyderabad', 1200),
('2026-11-02', 'Hyderabad', 1350),
('2026-11-03', 'Hyderabad', 1100),
('2026-11-05', 'Hyderabad', 1420),
('2026-11-06', 'Hyderabad', 1380),
('2026-11-07', 'Hyderabad', 1500),
('2026-11-08', 'Hyderabad', 1610),
('2026-11-10', 'Hyderabad', 1280),
('2026-11-11', 'Hyderabad', 1450),
('2026-11-12', 'Hyderabad', 1390),
('2026-11-14', 'Hyderabad', 1525);
