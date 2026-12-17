-- Driver Fares and Tips Without Double Counting
-- Problem and online runner: https://sikhonow.in/sql-practice/driver-earnings-join-fanout

CREATE TABLE drivers (driver_id INTEGER, name TEXT);
INSERT INTO drivers VALUES
(1, 'Balwinder Singh'),
(2, 'Mohammed Rafiq'),
(3, 'Suresh Gowda'),
(4, 'Anita Kumari');
CREATE TABLE rides (ride_id INTEGER, driver_id INTEGER, fare INTEGER);
INSERT INTO rides VALUES
(101, 1, 240),
(102, 1, 180),
(103, 1, 320),
(104, 2, 150),
(105, 2, 410),
(106, 3, 275);
CREATE TABLE tips (tip_id INTEGER, driver_id INTEGER, amount INTEGER);
INSERT INTO tips VALUES
(1, 1, 20),
(2, 1, 30),
(3, 2, 50),
(4, 2, 10),
(5, 2, 15);
