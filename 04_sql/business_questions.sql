CREATE DATABASE hr_attrition_analytics;
USE hr_attrition_analytics;
-- ============================================
-- HR ATTRITION ANALYTICS - BUSINESS QUESTIONS
-- Dataset: IBM HR Analytics Employee Attrition (1,470 employees)
-- ============================================


-- Q1: What is the overall attrition rate across the company?
SELECT 
    Attrition,
    COUNT(*) AS employee_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM employees), 2) AS percentage
FROM employees
GROUP BY Attrition;


-- Q2: Does working overtime affect attrition rate?
SELECT 
    OverTime,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM employees
GROUP BY OverTime;


-- Q3: Which income band has the highest attrition rate?
SELECT 
    Income_Band,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM employees
GROUP BY Income_Band
ORDER BY attrition_rate_pct DESC;


-- Q4: Which tenure stage sees the most attrition?
SELECT 
    Tenure_Bucket,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM employees
GROUP BY Tenure_Bucket
ORDER BY attrition_rate_pct DESC;


-- Q5: Which specific Department + JobRole combinations have the highest attrition? (Top 5)
SELECT 
    Department,
    JobRole,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM employees
GROUP BY Department, JobRole
HAVING COUNT(*) >= 10   -- exclude tiny groups where % swings wildly on a handful of people
ORDER BY attrition_rate_pct DESC
LIMIT 5;


-- Q6: Rank departments by attrition rate using a window function
SELECT 
    Department,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct,
    RANK() OVER (ORDER BY SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) DESC) AS attrition_rank
FROM employees
GROUP BY Department;


-- Q7: What is the estimated total cost of attrition, by department?
-- Uses Est_Replacement_Cost (9x monthly salary) calculated in Python, summed only for employees who actually left
SELECT 
    Department,
    SUM(CASE WHEN Attrition = 'Yes' THEN Est_Replacement_Cost ELSE 0 END) AS total_attrition_cost,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_lost
FROM employees
GROUP BY Department
ORDER BY total_attrition_cost DESC;


-- Q8: Average Risk Score comparison — did our engineered Risk Score actually separate leavers from stayers?
SELECT 
    Attrition,
    ROUND(AVG(Risk_Score), 3) AS avg_risk_score,
    COUNT(*) AS employee_count
FROM employees
GROUP BY Attrition;


-- Q9: Risk Category breakdown — how many employees fall into each risk tier, and what % actually left?
SELECT 
    Risk_Category,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM employees
GROUP BY Risk_Category
ORDER BY attrition_rate_pct DESC;


-- Q10: Top 10 highest-risk employees who are STILL WITH the company (actionable retention list)
SELECT 
    EmployeeNumber,
    Department,
    JobRole,
    MonthlyIncome,
    Risk_Score,
    Risk_Category
FROM employees
WHERE Attrition = 'No'
ORDER BY Risk_Score DESC
LIMIT 10;