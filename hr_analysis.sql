-- HR Employee Analysis Project
-- Author: Niraj Pandey | Data Analyst
-- LinkedIn: https://www.linkedin.com/in/niraj-analytics
-- GitHub: https://github.com/nirajanalytics-glitch

-- =============================================
-- DATABASE SETUP
-- =============================================

CREATE DATABASE IF NOT EXISTS hr_analysis;
USE hr_analysis;

-- =============================================
-- TABLE CREATION
-- =============================================

CREATE TABLE IF NOT EXISTS hr_employees (
    Employee_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(50),
    Age INT,
    Gender VARCHAR(10),
    Department VARCHAR(50),
    Job_Role VARCHAR(50),
    Education VARCHAR(50),
    Joining_Date DATE,
    Experience_Years INT,
    Salary INT,
    Monthly_Income INT,
    Performance_Rating INT,
    Job_Satisfaction INT,
    Work_Life_Balance INT,
    Attrition VARCHAR(5)
);

-- =============================================
-- BASIC ANALYSIS
-- =============================================

-- Q1: Total Employees
SELECT COUNT(*) AS Total_Employees 
FROM hr_employees;

-- Q2: Department wise Employee Count
SELECT Department, COUNT(*) AS Total_Employees 
FROM hr_employees 
GROUP BY Department;

-- Q3: Gender Distribution
SELECT Gender, COUNT(*) AS Total 
FROM hr_employees 
GROUP BY Gender;

-- =============================================
-- SALARY ANALYSIS
-- =============================================

-- Q4: Highest, Lowest, Average Salary
SELECT 
    MAX(Salary) AS Highest_Salary,
    MIN(Salary) AS Lowest_Salary,
    AVG(Salary) AS Average_Salary
FROM hr_employees;

-- Q5: Department wise Salary
SELECT Department, 
    AVG(Salary) AS Avg_Salary,
    MAX(Salary) AS Max_Salary,
    MIN(Salary) AS Min_Salary
FROM hr_employees 
GROUP BY Department;

-- Q6: Top 5 Highest Paid Employees
SELECT Name, Department, Job_Role, Salary 
FROM hr_employees 
ORDER BY Salary DESC 
LIMIT 5;

-- =============================================
-- ATTRITION ANALYSIS
-- =============================================

-- Q7: Total Attrition Count
SELECT Attrition, COUNT(*) AS Total_Employees
FROM hr_employees
GROUP BY Attrition;

-- Q8: Department wise Attrition Rate
SELECT Department, 
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Attrited,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Attrition_Rate_Percent
FROM hr_employees
GROUP BY Department;

-- Q9: Age Group wise Attrition
SELECT 
    CASE 
        WHEN Age < 25 THEN 'Below 25'
        WHEN Age BETWEEN 25 AND 30 THEN '25-30'
        WHEN Age BETWEEN 31 AND 35 THEN '31-35'
        ELSE 'Above 35'
    END AS Age_Group,
    COUNT(*) AS Total,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Attrited
FROM hr_employees
GROUP BY Age_Group;

-- =============================================
-- PERFORMANCE ANALYSIS
-- =============================================

-- Q10: Performance Rating wise Count
SELECT Performance_Rating, 
    COUNT(*) AS Total_Employees
FROM hr_employees
GROUP BY Performance_Rating
ORDER BY Performance_Rating DESC;

-- Q11: Best Performing Department
SELECT Department, 
    ROUND(AVG(Performance_Rating), 2) AS Avg_Performance
FROM hr_employees
GROUP BY Department
ORDER BY Avg_Performance DESC;

-- Q12: Low Performance + High Attrition Risk
SELECT Name, Department, Job_Role,
    Performance_Rating, Job_Satisfaction, Attrition
FROM hr_employees
WHERE Performance_Rating <= 2 
AND Job_Satisfaction <= 2;

-- =============================================
-- EXPERIENCE ANALYSIS
-- =============================================

-- Q13: Experience wise Salary
SELECT 
    CASE 
        WHEN Experience_Years <= 2 THEN 'Junior (0-2 years)'
        WHEN Experience_Years BETWEEN 3 AND 5 THEN 'Mid (3-5 years)'
        WHEN Experience_Years BETWEEN 6 AND 8 THEN 'Senior (6-8 years)'
        ELSE 'Expert (9+ years)'
    END AS Experience_Level,
    COUNT(*) AS Total_Employees,
    ROUND(AVG(Salary), 0) AS Avg_Salary
FROM hr_employees
GROUP BY Experience_Level
ORDER BY Avg_Salary DESC;

-- Q14: Work Life Balance wise Attrition
SELECT Work_Life_Balance,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Attrited,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Attrition_Rate
FROM hr_employees
GROUP BY Work_Life_Balance
ORDER BY Work_Life_Balance;

-- Q15: Job Satisfaction wise Performance
SELECT Job_Satisfaction,
    ROUND(AVG(Performance_Rating), 2) AS Avg_Performance,
    COUNT(*) AS Total_Employees
FROM hr_employees
GROUP BY Job_Satisfaction
ORDER BY Job_Satisfaction DESC;