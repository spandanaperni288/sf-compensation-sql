# SF City Employee Compensation Analysis

**SQL · MySQL · Power BI · Excel · Data Cleaning · EDA · Window Functions · Dashboarding · HR Analytics**

**Dataset:** [SF City Employee Compensation – Kaggle](#)
**Scope:** ~148,000 employee records, 2011–2014

---

## Project Overview

End-to-end SQL and Power BI analysis of ~148,000 San Francisco city employee compensation records (2011–2014). Excel was used for initial data inspection and validation before importing the dataset into MySQL for analysis. The project examines payroll trends, compensation equity, overtime dependency, and data quality, with findings presented through an interactive executive dashboard.

---

## Key Findings

- Total payroll cost grew **[X]%** from 2011 to 2014, driven primarily by **[job title/group]**
- **[Job title]** relies most heavily on overtime, with overtime accounting for **[X]%** of total compensation
- **[X]** employees earned above $100K in total compensation, representing **[X]%** of the workforce
- The gap between high earners (90th percentile) and low earners (25th percentile) is **[X]x**, concentrated in **[job title/group]**

*(Replace bracketed values with your actual query outputs before publishing.)*

---

## Interactive Power BI Dashboard

Built on top of the SQL analysis, the dashboard includes:

- **Executive KPI cards** — Total Payroll, Average Salary, Median Salary, Highest Paid Employee, Total Overtime, Employees Earning $100K+
- **Payroll trend view** — total payroll cost by year (2011–2014)
- **Compensation distribution view** — salary percentiles and high vs. low earner gap
- **Overtime dependency view** — overtime as % of total comp, by job title and over time
- **Job title comparison view** — highest-cost roles and average total comp by group

*(Add a screenshot of the dashboard here — e.g. `![Dashboard Preview](assets/dashboard.png)`)*

---

## Key KPIs Tracked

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

**Data Quality & Exploration**
- Are there nulls or zero values across pay columns?
- How many employees are on record per year?
- What is the overall salary range and compensation spread?

**Pay Distribution & Equity**
- Are most employees paid similarly, or is there a wide earnings gap?
- What are the 25th, 50th, 75th, and 90th percentile salary cutoffs?
- How many employees earn above $100K?
- What is the high earner vs. low earner gap?

**Compensation Breakdown**
- What percentage of total compensation is base salary vs. overtime vs. benefits?
- Which job titles account for the highest payroll cost?
- Which job title groups have the highest average total compensation?
- Are certain job title groups overpaying relative to the city average?

**Payroll Trends Over Time**
- How has total payroll cost grown year over year?
- Has average salary increased consistently from 2011–2014?
- Which job titles saw the fastest compensation growth?

**Overtime Analysis**
- Which job titles rely most heavily on overtime as a share of total pay?
- Is the city's overtime spend growing as a percentage of payroll over time?
- Which employees earn more in overtime than in base salary?
- Which job title groups have the highest total overtime bills?

---

## Data Preparation

Before analysis, the dataset was audited and cleaned in SQL:

- Audited all pay columns for NULL values and quantified how many rows were affected
- Flagged zero-value compensation records rather than silently dropping them, documenting them as likely terminated or part-year employees
- Used `NULLIF` to safely handle division-by-zero in percentage calculations (e.g. overtime as % of total comp)
- Standardized aggregation logic across years so year-over-year comparisons are apples-to-apples
- Verified row counts at each transformation step to catch silent data loss

---

## Data Limitations

- The dataset has **no dedicated department column** — `JobTitle` is used as the grouping proxy wherever "department-level" comparisons are referenced throughout this analysis
- Compensation data spans 2011–2014 only and does not reflect current SF city pay scales
- Zero-pay records were retained and flagged rather than removed, which may slightly affect aggregate averages if not filtered per-query

---

## Tech Stack

- **MySQL** — data cleaning, transformation, and analytical queries (window functions, percentile calculations)
- **Excel** — initial data inspection and validation
- **Power BI** — dashboard build, DAX measures, and data modeling

---

## Repo Structure

```
├── sql/              # Cleaning + analysis queries
├── data/             # Raw/processed dataset (or link if not included)
├── dashboard/         # Power BI file (.pbix)
└── README.md
```
