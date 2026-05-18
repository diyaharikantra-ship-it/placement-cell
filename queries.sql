USE placement_management;

-- 1. View all students
SELECT * FROM students;

-- 2. View all companies
SELECT * FROM companies;

-- 3. View all jobs with company names
SELECT j.job_id, c.company_name, j.role, j.location, j.deadline
FROM jobs j
JOIN companies c ON j.company_id = c.company_id;

-- 4. View all applications
SELECT a.application_id, s.name AS student_name, c.company_name, j.role, a.status
FROM applications a
JOIN students s ON a.student_id = s.student_id
JOIN jobs j ON a.job_id = j.job_id
JOIN companies c ON j.company_id = c.company_id;

-- 5. View selected students
SELECT s.name, c.company_name, r.status
FROM results r
JOIN students s ON r.student_id = s.student_id
JOIN companies c ON r.company_id = c.company_id;

-- 6. Eligible students for each company
SELECT s.name, s.cgpa, c.company_name, c.eligibility_cgpa
FROM students s
JOIN companies c ON s.cgpa >= c.eligibility_cgpa;

-- 7. Number of selected students per company
SELECT c.company_name, COUNT(*) AS total_selected
FROM results r
JOIN companies c ON r.company_id = c.company_id
GROUP BY c.company_name;