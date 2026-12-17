-- IPL Season Strike Rate (Ratio of Sums)
-- Problem and online runner: https://sikhonow.in/sql-practice/ipl-strike-rate-ratio-of-sums

CREATE TABLE batting (match_id INTEGER, season INTEGER, batter TEXT, runs INTEGER, balls INTEGER);
INSERT INTO batting VALUES
(1, 2025, 'A. Kulkarni', 45, 30),
(2, 2025, 'A. Kulkarni', 8, 12),
(3, 2025, 'A. Kulkarni', 62, 38),
(1, 2025, 'R. Bhatia', 20, 9),
(2, 2025, 'R. Bhatia', 3, 6),
(3, 2025, 'R. Bhatia', 0, 0),
(1, 2025, 'S. Menon', 33, 25),
(2, 2025, 'S. Menon', 51, 29),
(4, 2025, 'S. Menon', 12, 10),
(3, 2025, 'V. Chauhan', 70, 41),
(4, 2025, 'V. Chauhan', 5, 9),
(9, 2024, 'R. Bhatia', 90, 40);
