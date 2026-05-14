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