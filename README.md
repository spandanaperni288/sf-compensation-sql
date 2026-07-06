# SF City Employee Compensation Analysis

`SQL` `MySQL` `Power BI` `Excel` `Data Cleaning` `EDA` `Window Functions` `Dashboarding` `HR Analytics`

**Dataset:** [SF City Employee Compensation – Kaggle](https://www.kaggle.com/datasets/kaggle/sf-salaries)
**Rows:** ~148,000 employee records across 2011–2014

---

## Project Overview

Conducted an end-to-end SQL and Power BI analysis of approximately 148,000 San Francisco employee compensation records (2011–2014). Excel was used for initial data inspection and validation before importing the dataset into MySQL for analysis. The project focused on payroll trends, compensation equity, overtime dependency, and data quality, with findings presented through an interactive executive dashboard.

---

## Interactive Power BI Dashboard

Built a Power BI dashboard on top of the SQL analysis, including:

- **Executive KPI cards** — Total Payroll, Average Salary, Highest Paid Employee, Total Overtime, Employees Earning $100K+, Median Salary
- **Payroll trend view** — total payroll cost by year (2011–2014)
- **Compensation distribution view** — salary percentiles and high vs. low earner gap
- **Overtime dependency view** — overtime as % of total comp by job title and over time
- **Department/job title comparison view** — highest-cost roles and average total comp by group

### Key KPIs Tracked
| KPI | Description |
|---|---|
| Total Payroll | Sum of total compensation across all employees |
| Average Salary | Mean base salary across the dataset |
| Median Salary | 50th percentile salary (less skewed by high earners) |
| Highest Paid Employee | Max total compensation on record |
| Total Overtime | Sum of overtime pay across all employees |
| Employees > $100K | Count of employees earning above $100K in total comp |

---

## Business Questions Answered

### Data Quality & Exploration
- Are there nulls or zero values across pay columns?
- How many employees are on record per year?
- What is the overall salary range and compensation spread?

### Pay Distribution & Equity
- Are most employees paid similarly, or is there a wide earnings gap?
- What are the 25th, 50th, 75th, and 90th percentile salary cutoffs?
- How many employees earn above $100K?
- What is the high earner vs low earner gap?

### Compensation Breakdown
- What percentage of total compensation is base salary vs overtime vs benefits?
- Which job titles account for the highest payroll cost?
- Which job title groups have the highest average total compensation?
- Are certain job title groups overpaying relative to the city average?

*(Note: the dataset has no dedicated department column, so `JobTitle` is used as the grouping proxy wherever "department-level" comparisons are referenced throughout this README.)*

### Payroll Trends Over Time
- How has total payroll cost grown year over year?
- Has average salary increased consistently from 2011–2014?
- Which job titles saw the fastest compensation growth?

### Overtime Analysis
- Which job titles rely most heavily on overtime as a share of total pay?
- Is the city's overtime spend growing as a percentage of payroll over time?
- Which employees earn more in overtime than in base salary?
- Which job title groups have the highest total overtime bills?

---

## Data Preparation

Before analysis, the dataset was audited and cleaned in SQL:

- Audited all pay columns for NULL values and quantified how many rows were affected
- Flagged zero-value compensation records rather than silently dropping them, and documented them as likely terminated or part-year employees
- Used `NULLIF` to safely handle division-by-zero in percentage calculations (e.g. overtime as % of total comp)
- Standardized aggregation logic across years so year-over-year comparisons are apples-to-apples
- Verified row counts
