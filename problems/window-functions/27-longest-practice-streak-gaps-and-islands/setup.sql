-- Longest Daily Practice Streak (Gaps and Islands)
-- Problem and online runner: https://sikhonow.in/sql-practice/longest-practice-streak-gaps-and-islands

CREATE TABLE practice_log (student TEXT, practice_date TEXT);
INSERT INTO practice_log VALUES
('Riya', '2026-11-01'), ('Riya', '2026-11-02'), ('Riya', '2026-11-03'), ('Riya', '2026-11-03'),
('Riya', '2026-11-04'), ('Riya', '2026-11-06'), ('Riya', '2026-11-07'),
('Sahil', '2026-11-02'), ('Sahil', '2026-11-03'), ('Sahil', '2026-11-05'), ('Sahil', '2026-11-06'),
('Sahil', '2026-11-07'), ('Sahil', '2026-11-09'), ('Sahil', '2026-11-10'), ('Sahil', '2026-11-11'),
('Tanya', '2026-11-01'), ('Tanya', '2026-11-03'), ('Tanya', '2026-11-05'),
('Uday', '2026-11-08'), ('Uday', '2026-11-09'), ('Uday', '2026-11-10'), ('Uday', '2026-11-11'), ('Uday', '2026-11-12');
