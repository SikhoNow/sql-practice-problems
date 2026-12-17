-- CSE and ECE Students With 60 to 75 in DBMS
-- Problem and online runner: https://sikhonow.in/sql-practice/dbms-marks-and-or-precedence

CREATE TABLE college_marks (roll_no TEXT, student_name TEXT, branch TEXT, subject TEXT, marks INTEGER);
INSERT INTO college_marks VALUES
('21CS001', 'Aditi Rao', 'CSE', 'DBMS', 72),
('21CS002', 'Rahul Nair', 'CSE', 'DBMS', 58),
('21CS003', 'Pooja Iyer', 'CSE', 'DBMS', 75),
('21CS001', 'Aditi Rao', 'CSE', 'OS', 64),
('21EC004', 'Manish Kumar', 'ECE', 'DBMS', 60),
('21EC005', 'Sneha Reddy', 'ECE', 'DBMS', 81),
('21EC006', 'Vivek Singh', 'ECE', 'DBMS', NULL),
('21ME007', 'Tanvi Desai', 'MECH', 'DBMS', 68),
('21CS008', 'Harsh Jain', 'CSE', 'DBMS', 66),
('21EC004', 'Manish Kumar', 'ECE', 'Signals', 70),
('21IT009', 'Nikhil Gupta', 'IT', 'DBMS', 74),
('21CS002', 'Rahul Nair', 'CSE', 'OS', 61);
