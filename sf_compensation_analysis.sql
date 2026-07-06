CREATE DATABASE sf_compensation;
USE sf_compensation;

CREATE TABLE salaries (
    Id              INT,
    EmployeeName    VARCHAR(100),
    JobTitle        VARCHAR(100),
    BasePay         FLOAT,
    OvertimePay     FLOAT,
    OtherPay        FLOAT,
    Benefits        FLOAT,
    TotalPay        FLOAT,
    TotalPayBenefits FLOAT,
    Year            INT,
    Notes           VARCHAR(255),
    Agency          VARCHAR(100),
    Status          VARCHAR(50)
);

SELECT *
FROM salaries
LIMIT 10;

SELECT COUNT(*)
FROM salaries;


-- Are certain departments overpaying employees?
SELECT JobTitle, AVG(BasePay) avg_salary
FROM salaries
GROUP BY JobTitle
HAVING AVG(BasePay) > (SELECT AVG(BasePay) FROM salaries)
ORDER BY avg_salary DESC;

SELECT AVG(BasePay)
FROM salaries;

-- Which job titles earn the most overtime?
SELECT JobTitle, SUM(OvertimePay) as total_overtime_pay
FROM salaries
GROUP BY JobTitle
ORDER BY total_overtime_pay DESC;

--  How has the total payroll grown year over year?
SELECT Year, SUM(TotalPay) as total_payroll,
LAG(SUM(TotalPay), 1) OVER (ORDER BY Year ASC) as prev_payroll
FROM salaries
GROUP BY Year
ORDER BY Year ASC;

-- Are benefits distributed fairly across departments?
SELECT JobTitle, ROUND(AVG(Benefits), 0) as avg_benefits
FROM salaries
GROUP BY JobTitle
ORDER BY avg_benefits DESC;

-- Has the average salary gone up each year from 2011–2014? (Compensation Trends Over Time )
SELECT Year, AVG(TotalPay) as avg_totalpay,
LAG(AVG(TotalPay), 1) OVER (ORDER BY Year ASC) as prev_year_avg,
AVG(TotalPay) - LAG(AVG(TotalPay), 1) OVER (ORDER BY Year ASC) AS salary_growth
FROM salaries
GROUP BY Year
ORDER BY Year ASC;

-- Which departments have the highest average total compensation? (Top Paying Departments & Job Titles)
SELECT JobTitle, AVG(TotalPay) as avg_total_comp
FROM salaries
GROUP BY JobTitle
ORDER BY avg_total_comp DESC
LIMIT 10;

-- Which employees or departments rely heavily on overtime pay? (Overtime Analysis)
-- Dept level
SELECT JobTitle, COUNT(*) AS employee_count, SUM(OvertimePay) AS total_overtime,
ROUND(SUM(OvertimePay) * 100.0 / NULLIF(SUM(TotalPay), 0), 2) AS overtime_pct
FROM salaries
GROUP BY JobTitle
ORDER BY overtime_pct DESC;

-- What percentage of total compensation is base salary vs benefits?
SELECT ROUND(SUM(BasePay)/NULLIF(SUM(TotalPayBenefits),0)*100.0,2) as base_pay_pct, 
ROUND(SUM(Benefits)/NULLIF(SUM(TotalPayBenefits),0)*100.0,2) as benefits_pct
FROM salaries;

-- Are most employees paid similarly or is there a huge gap between low and high earners?
SELECT 
    MIN(TotalPayBenefits) AS min_pay,
    MAX(TotalPayBenefits) AS max_pay,
    ROUND(AVG(TotalPayBenefits), 2) AS avg_pay,
    ROUND(STDDEV(TotalPayBenefits), 2) AS std_dev
FROM salaries;


-- Data Exploration & Cleaning

-- How many employees per year?
SELECT Year, COUNT(*) as employee_count
FROM salaries
GROUP BY Year
ORDER BY Year ASC;

--- Are there nulls or weird values?
SELECT SUM(CASE WHEN BasePay is NULL THEN 1 ELSE 0 END) as null_basepay,
 SUM(CASE WHEN OvertimePay is NULL THEN 1 ELSE 0 END) as null_overtimepay,
 SUM(CASE WHEN OtherPay is NULL THEN 1 ELSE 0 END) as null_otherpay,
 SUM(CASE WHEN Benefits is NULL THEN 1 ELSE 0 END) as null_benefits,
 SUM(CASE WHEN TotalPay is NULL THEN 1 ELSE 0 END) as null_totalpay,
 SUM(CASE WHEN TotalPayBenefits is NULL THEN 1 ELSE 0 END) as null_totalpaybenefits
FROM salaries;

-- Are there any zero values?
SELECT 
 SUM(CASE WHEN BasePay = 0 THEN 1 ELSE 0 END) as zero_basepay,
 SUM(CASE WHEN OvertimePay = 0 THEN 1 ELSE 0 END) as zero_overtimepay,
 SUM(CASE WHEN OtherPay = 0 THEN 1 ELSE 0 END) as zero_otherpay,
 SUM(CASE WHEN Benefits = 0 THEN 1 ELSE 0 END) as zero_benefits,
 SUM(CASE WHEN TotalPay = 0 THEN 1 ELSE 0 END) as zero_totalpay,
 SUM(CASE WHEN TotalPayBenefits = 0 THEN 1 ELSE 0 END) as zero_totalpaybenefits
FROM salaries;

-- What's the salary range?
SELECT MAX(TotalPay) as max_pay, MIN(TotalPay) as min_pay
FROM salaries;


-- Average, min, max total compensation
SELECT MAX(TotalPayBenefits) as max_comp, MIN(TotalPayBenefits) as min_comp, 
ROUND(AVG(TotalPayBenefits), 2) as avg_comp
FROM salaries;

-- Total payroll cost per year
SELECT Year, SUM(TotalPayBenefits) AS total_payroll_cost
FROM salaries
GROUP BY Year
ORDER BY Year DESC;

-- Salary vs overtime vs benefits breakdown
SELECT 
    ROUND(SUM(BasePay)/NULLIF(SUM(TotalPayBenefits),0)*100.0, 2) AS base_pay_pct,
    ROUND(SUM(OvertimePay)/NULLIF(SUM(TotalPayBenefits),0)*100.0, 2) AS overtime_pct,
    ROUND(SUM(OtherPay)/NULLIF(SUM(TotalPayBenefits),0)*100.0, 2) AS otherpay_pct,
    ROUND(SUM(Benefits)/NULLIF(SUM(TotalPayBenefits),0)*100.0, 2) AS benefits_pct
FROM salaries;

-- "Which departments/roles cost the city the most?"
SELECT JobTitle, SUM(TotalPayBenefits) as total_spent
FROM salaries
GROUP BY JobTitle
ORDER BY total_spent DESC;

-- Top 10 highest paid job titles/departments
SELECT JobTitle, COUNT(*) AS employee_count, ROUND(AVG(TotalPayBenefits), 2) as avg_spent
FROM salaries
GROUP BY JobTitle
ORDER BY avg_spent DESC
LIMIT 10;

-- Headcount by department
SELECT JobTitle, COUNT(*) as employee_count
FROM salaries
GROUP BY JobTitle
ORDER BY employee_count DESC;

-- Is the city overspending on overtime?
SELECT Year, SUM(OvertimePay)/NULLIF(SUM(TotalPaybenefits),0)*100 as overtime_PCT
FROM salaries
GROUP BY Year
ORDER BY Year ASC;

-- Who earns more overtime than base salary?
SELECT EmployeeName, BasePay, OvertimePay
FROM salaries
WHERE OvertimePay > BasePay
ORDER BY OvertimePay DESC;

-- Which departments have the highest overtime bills?
SELECT JobTitle, SUM(OvertimePay) AS total_overtimebills
FROM salaries
GROUP BY JobTitle
ORDER BY total_overtimebills DESC;


-- How has compensation changed over time?
SELECT Year, AVG(BasePay) as avg_basepay, AVG(Overtimepay) as avg_overtimepay, 
AVG(OtherPay) as avg_otherpay, AVG(Benefits) as avg_benefits, AVG(TotalPayBenefits) as avg_totalpaybenefits
FROM salaries
GROUP BY Year
ORDER BY Year ASC;

-- Salary growth from 2011–2014
SELECT Year, AVG(TotalPay) as avg_totalpay,
ROUND(LAG(AVG(Totalpay), 1) OVER (ORDER BY Year ASC), 2) as prev_year_avg
FROM salaries
GROUP BY Year
ORDER BY Year ASC;

-- Which departments grew the fastest?
SELECT Year, JobTitle, AVG(TotalPay) as avg_totalpay,
LAG(AVG(TotalPay), 1) OVER (PARTITION BY JobTitle ORDER BY Year ASC) as prev_year_avg,
AVG(TotalPay) - LAG(AVG(TotalPay), 1) OVER (PARTITION BY JobTitle ORDER BY Year ASC) as diff
FROM salaries
GROUP BY Year, JobTitle
ORDER BY diff DESC;



-- Salary percentiles (25th, 50th, 75th, 90th)
SELECT 
    (SELECT ROUND(TotalPay, 2) 
     FROM salaries 
     ORDER BY TotalPay 
     LIMIT 1 
     OFFSET 27971) AS percentile_25,
    (SELECT ROUND(TotalPay, 2) 
     FROM salaries 
     ORDER BY TotalPay 
     LIMIT 1 
     OFFSET 55943) AS percentile_50,
    (SELECT ROUND(TotalPay, 2) 
     FROM salaries 
     ORDER BY TotalPay 
     LIMIT 1 
     OFFSET 83914) AS percentile_75,
    (SELECT ROUND(TotalPay, 2) 
     FROM salaries 
     ORDER BY TotalPay 
     LIMIT 1 
     OFFSET 100697) AS percentile_90
FROM salaries
LIMIT 1;

-- How many employees earn above $100K?
SELECT COUNT(*) as employee_count
FROM salaries
WHERE TotalPay > 100000;

-- High earner vs low earner gap
SELECT 
    MAX(TotalPay) AS highest_salary,
    MIN(TotalPay) AS lowest_salary,
    MAX(TotalPay) - MIN(TotalPay) AS gap
FROM salaries
WHERE TotalPay > 0;



