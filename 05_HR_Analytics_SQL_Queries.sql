show databases;
use project_hr_analytics;
show tables;
select * from HR;

SELECT COUNT(*) AS total_columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'project_hr_analytics'
AND TABLE_NAME = 'HR';


SELECT * FROM project_hr_analytics.HR;
SELECT COUNT(*) FROM HR;
DESCRIBE HR;

SELECT
COUNT(*) AS total_rows,
SUM(CASE WHEN id IS NULL THEN 1 ELSE 0 END) AS missing_id,
SUM(CASE WHEN first_name IS NULL THEN 1 ELSE 0 END) AS missing_first_name,
SUM(CASE WHEN last_name IS NULL THEN 1 ELSE 0 END) AS missing_last_name
FROM HR;

SELECT
COUNT(*) AS total_rows,
SUM(id IS NULL) AS missing_id,
SUM(first_name IS NULL) AS missing_first_name,
SUM(last_name IS NULL) AS missing_last_name,
SUM(birthdate IS NULL) AS missing_birthdate,
SUM(Age IS NULL) AS missing_age,
SUM(gender IS NULL) AS missing_gender,
SUM(race IS NULL) AS missing_race,
SUM(department IS NULL) AS missing_department,
SUM(jobtitle IS NULL) AS missing_jobtitle,
SUM(location IS NULL) AS missing_location,
SUM(hire_date IS NULL) AS missing_hire_date,
SUM(termdate IS NULL) AS missing_termdate,
SUM(location_city IS NULL) AS missing_location_city,
SUM(location_state IS NULL) AS missing_location_state
FROM HR;
SELECT id, COUNT(*) AS duplicate_count
FROM HR
GROUP BY id
HAVING COUNT(*) > 1;
SELECT COUNT(*) AS duplicate_records
FROM (
    SELECT first_name, last_name, birthdate, Age, gender,
           race, department, jobtitle, location, hire_date,
           termdate, location_city, location_state
    FROM HR
    GROUP BY first_name, last_name, birthdate, Age, gender,
             race, department, jobtitle, location, hire_date,
             termdate, location_city, location_state
    HAVING COUNT(*) > 1
) AS duplicates;

SELECT *
FROM HR
WHERE Age <= 0 OR Age > 100;
SELECT gender, COUNT(*) AS employee_count
FROM HR
GROUP BY gender;
SELECT department, COUNT(*) AS employee_count
FROM HR
GROUP BY department
ORDER BY employee_count DESC;
SELECT race, COUNT(*) AS employee_count
FROM HR
GROUP BY race
ORDER BY employee_count DESC;
SELECT jobtitle, COUNT(*) AS employee_count
FROM HR
GROUP BY jobtitle
ORDER BY employee_count DESC;
SELECT location, COUNT(*) AS employee_count
FROM HR
GROUP BY location
ORDER BY employee_count DESC;
SELECT *
FROM HR
WHERE STR_TO_DATE(hire_date, '%d-%m-%Y') IS NULL;
SELECT hire_date
FROM HR
LIMIT 10;

SELECT *
FROM HR
WHERE STR_TO_DATE(birthdate, '%d-%m-%Y') IS NULL
   OR STR_TO_DATE(birthdate, '%d-%m-%Y') > CURDATE();
   SELECT *
FROM HR
WHERE termdate IS NOT NULL
AND STR_TO_DATE(termdate, '%Y-%m-%d %H:%i:%s UTC') IS NULL;
SELECT COUNT(*) AS invalid_termination_dates
FROM HR
WHERE termdate IS NOT NULL
AND TRIM(termdate) <> ''
AND STR_TO_DATE(termdate, '%Y-%m-%d %H:%i:%s UTC') IS NULL;

SELECT COUNT(*) AS terminated_employees
FROM HR
WHERE termdate IS NOT NULL
AND termdate <> '';

SELECT location_city, COUNT(*) AS employee_count
FROM HR
GROUP BY location_city
ORDER BY employee_count DESC;
SELECT location_state, COUNT(*) AS employee_count
FROM HR
GROUP BY location_state
ORDER BY employee_count DESC;
SELECT
COUNT(CASE WHEN location_city IS NULL OR location_city = '' THEN 1 END) AS missing_city,
COUNT(CASE WHEN location_state IS NULL OR location_state = '' THEN 1 END) AS missing_state
FROM HR;
SELECT
SUM(TRIM(first_name) = '') AS empty_first_name,
SUM(TRIM(last_name) = '') AS empty_last_name,
SUM(TRIM(gender) = '') AS empty_gender,
SUM(TRIM(race) = '') AS empty_race,
SUM(TRIM(department) = '') AS empty_department,
SUM(TRIM(jobtitle) = '') AS empty_jobtitle,
SUM(TRIM(location) = '') AS empty_location
FROM HR;

SELECT
SUM(first_name = '') AS empty_first_name,
SUM(last_name = '') AS empty_last_name,
SUM(gender = '') AS empty_gender,
SUM(race = '') AS empty_race,
SUM(department = '') AS empty_department,
SUM(jobtitle = '') AS empty_jobtitle,
SUM(location = '') AS empty_location
FROM HR;

SELECT *
FROM HR
WHERE termdate IS NOT NULL
AND termdate <> ''
AND STR_TO_DATE(termdate, '%Y-%m-%d %H:%i:%s UTC')
< STR_TO_DATE(hire_date, '%d-%m-%Y');
SELECT
    CASE
        WHEN termdate IS NULL OR termdate = '' THEN 'Active'
        ELSE 'Terminated'
    END AS employee_status,
    COUNT(*) AS employee_count
FROM HR
GROUP BY employee_status;
SELECT
COUNT(*) AS total_records,
COUNT(DISTINCT id) AS unique_employees,
COUNT(DISTINCT department) AS total_departments
FROM HR;

SELECT
    YEAR(hire_date) AS Hire_Year,
    COUNT(id) AS Total_Hires
FROM HR
GROUP BY YEAR(hire_date)
ORDER BY Hire_Year;

SELECT
    hire_date
FROM HR
LIMIT 10;
SELECT
    YEAR(STR_TO_DATE(hire_date, '%d-%m-%Y')) AS Hire_Year,
    COUNT(id) AS Total_Hires
FROM HR
GROUP BY YEAR(STR_TO_DATE(hire_date, '%d-%m-%Y'))
ORDER BY Hire_Year;