USE placement_management;

-- Students
INSERT INTO students (name, usn, branch, cgpa, email, phone) VALUES
('Rahul Kumar', '1RV21CS001', 'CSE', 8.5, 'rahul@example.com', '9876543210'),
('Priya Sharma', '1RV21CS002', 'ISE', 9.1, 'priya@example.com', '9876543211'),
('Amit Verma', '1RV21CS003', 'ECE', 7.8, 'amit@example.com', '9876543212');

-- Companies
INSERT INTO companies (company_name, package, eligibility_cgpa) VALUES
('Infosys', 6.50, 7.0),
('TCS', 5.00, 6.5),
('Wipro', 4.50, 6.0);

-- Jobs
INSERT INTO jobs (company_id, role, location, deadline) VALUES
(1, 'Software Engineer', 'Bangalore', '2026-06-30'),
(2, 'System Engineer', 'Hyderabad', '2026-07-15'),
(3, 'Project Engineer', 'Pune', '2026-07-20');

-- Applications
INSERT INTO applications (student_id, job_id, status) VALUES
(1, 1, 'Applied'),
(2, 1, 'Applied'),
(3, 2, 'Applied');

-- Results
INSERT INTO results (student_id, company_id, status) VALUES
(1, 1, 'Selected'),
(2, 2, 'Selected');