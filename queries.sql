-- 1. Show all companies
SELECT * FROM companies;

-- 2. Show only company name and location
SELECT name, location FROM companies;

-- 3. Show companies in a specific location
SELECT * FROM companies WHERE location = 'Sydney';

-- 4. Show all applications with company name and location
SELECT applications.role_title, applications.status, companies.name, companies.location
FROM applications
JOIN companies ON applications.company_id = companies.id;

-- 5. Show only applications with status 'Applied' plus company details
SELECT applications.role_title, applications.status, applications.date_applied, companies.name
FROM applications
JOIN companies ON applications.company_id = companies.id
WHERE applications.status = 'Applied';

-- 6. Count applications by status
SELECT status, COUNT(*) AS total
FROM applications
GROUP BY status;

-- 7. Count applications by industry
SELECT companies.industry, COUNT(*) AS total
FROM applications
JOIN companies ON applications.company_id = companies.id
GROUP BY companies.industry;

-- 8. Shows how many applications got to interview stage vs total
SELECT 
    COUNT(DISTINCT applications.id) AS total_applications,
    COUNT(DISTINCT interviews.application_id) AS applications_with_interviews
FROM applications
LEFT JOIN interviews ON applications.id = interviews.application_id;

-- 9. Shows interviews with role title and company name across three tables
SELECT interviews.date, interviews.type, interviews.stage, interviews.outcome,
       applications.role_title, companies.name
FROM interviews
JOIN applications ON interviews.application_id = applications.id
JOIN companies ON applications.company_id = companies.id;

-- 10. Shows interviews with outcome, role title and company name
SELECT applications.role_title, interviews.outcome, companies.name
FROM interviews
JOIN applications ON interviews.application_id = applications.id
JOIN companies ON applications.company_id = companies.id
WHERE interviews.outcome = 'Rejected';

-- 11. Count how many interviews each company has had
SELECT companies.name, COUNT(*) AS total
FROM interviews
JOIN applications ON interviews.application_id = applications.id
JOIN companies ON applications.company_id = companies.id
GROUP BY companies.name;

-- 12. Show applications that have not had any interview yet
SELECT applications.role_title, companies.name
FROM applications
LEFT JOIN interviews ON applications.id = interviews.application_id
JOIN companies ON applications.company_id = companies.id
WHERE interviews.application_id IS NULL;