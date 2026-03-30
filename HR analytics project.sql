CREATE DATABASE hr_analytics;
USE hr_analytics;

CREATE TABLE employees (
    Employee_ID INT PRIMARY KEY,
    Age INT,
    Gender VARCHAR(10),
    Department VARCHAR(50),
    Job_Role VARCHAR(50),
    Salary INT,
    Experience_Years INT,
    Education VARCHAR(50),
    Performance_Rating INT,
    Work_Life_Balance INT,
    Attrition VARCHAR(10)
);
ALTER TABLE employee DROP PRIMARY KEY;
CREATE TABLE employees_new (
    Employee_ID INT,
    Age INT,
    Gender VARCHAR(10),
    Department VARCHAR(50),
    Job_Role VARCHAR(50),
    Salary INT,
    Experience_Years INT,
    Education VARCHAR(50),
    Performance_Rating INT,
    Work_Life_Balance INT,
    Attrition VARCHAR(10)
);
-- View all data
SELECT * FROM employees_new;

-- Count total employees
SELECT COUNT(*) AS total_employees 
FROM employees_new;

-- Check distinct departments
SELECT DISTINCT Department 
FROM employees_new;

-- Overall attrition count
SELECT Attrition, COUNT(*) AS count
FROM employees_new
GROUP BY Attrition;

-- Attrition rate (%)
SELECT 
    (SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) AS attrition_rate
FROM employees_new;

-- Attrition by department
SELECT Department,
       COUNT(*) AS total,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count
FROM employees_new
GROUP BY Department
ORDER BY attrition_count DESC;

-- Average salary
SELECT AVG(Salary) AS avg_salary 
FROM employees_new;

-- Employees per job role in each department
SELECT Department, Job_Role, COUNT(*) AS count
FROM employees_new
GROUP BY Department, Job_Role
ORDER BY Department;

-- Attrition by job role
SELECT Job_Role,
       COUNT(*) AS total,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count
FROM employees_new
GROUP BY Job_Role
ORDER BY attrition_count DESC;

-- Avg salary by gender
SELECT Gender, AVG(Salary) AS avg_salary
FROM employees_new
GROUP BY Gender;

-- Attrition by gender
SELECT Gender,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count
FROM employees_new
GROUP BY Gender;

-- Attrition vs Work-life balance
SELECT Work_Life_Balance,
       COUNT(*) AS total,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count
FROM employees_new
GROUP BY Work_Life_Balance;

-- Highest paid employees
SELECT *
FROM employees_new
ORDER BY Salary DESC
LIMIT 10;

SELECT 
    Performance_Rating,
    COUNT(*) AS total_employees,
    AVG(Salary) AS avg_salary,
    MIN(Salary) AS min_salary,
    MAX(Salary) AS max_salary
FROM employees_new
GROUP BY Performance_Rating
ORDER BY Performance_Rating;

SELECT 
    Experience_Years,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 
        2
    ) AS attrition_rate_percentage
FROM employees_new
GROUP BY Experience_Years
ORDER BY Experience_Years;