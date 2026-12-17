-- Top 2 CGPAs per Branch (Ties Included)
-- Problem and online runner: https://sikhonow.in/sql-practice/top-2-cgpa-per-branch-dense-rank

CREATE TABLE semester_results (roll_no TEXT, name TEXT, branch TEXT, cgpa REAL);
INSERT INTO semester_results VALUES
('CS01', 'Aditya Rao', 'CSE', 9.4),
('CS02', 'Bhumika Shah', 'CSE', 9.1),
('CS03', 'Chaitanya Reddy', 'CSE', 9.1),
('CS04', 'Dhruv Agarwal', 'CSE', 8.7),
('CS05', 'Esha Pandey', 'CSE', 8.2),
('EC01', 'Farid Ansari', 'ECE', 8.9),
('EC02', 'Gauri Kulkarni', 'ECE', 8.9),
('EC03', 'Hemant Chawla', 'ECE', 8.5),
('EC04', 'Ira Banerjee', 'ECE', 7.8),
('ME01', 'Jatin Sood', 'MECH', 8.1),
('ME02', 'Kavya Nair', 'MECH', 7.9),
('ME03', 'Lokesh Yadav', 'MECH', NULL),
('ME04', 'Mitali Jain', 'MECH', 7.2);
