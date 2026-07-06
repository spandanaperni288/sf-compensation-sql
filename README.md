# SF City Employee Compensation Analysis
**Tools:** MySQL · Excel · Power BI  
**Dataset:** [SF City Employee Compensation – Kaggle](https://www.kaggle.com/datasets/kaggle/sf-salaries)  
**Rows:** ~148,000 employee records across 2011–2014

---

## Project Overview

End-to-end SQL analysis of San Francisco city employee compensation data, covering data quality auditing, pay distribution, payroll cost trends, and overtime dependency — structured to mirror real-world compensation audit and HR analytics workflows.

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
- Which job titles and departments cost the city the most?
- Which departments have the highest average total compensation?
- Are certain departments overpaying relative to the city average?

### Payroll Trends Over Time
- How has total payroll cost grown year over year?
- Has average salary increased consistently from 2011–2014?
- Which job titles saw the fastest compensation growth?

### Overtime Analysis
- Which job titles rely most heavily on overtime as a share of total pay?
- Is the city's overtime spend growing as a percentage of payroll over time?
- Which employees earn more in overtime than in base salary?
- Which departments have the highest total overtime bills?

---

## Key Findings

- **Overtime as % of total comp has increased year over year** — indicating a growing structural reliance on overtime rather than a one-time anomaly.
- **High earner vs low earner gap is significant** — STDDEV analysis confirms wide pay dispersion; the city's average salary is skewed upward by a small number of very high earners.
- **Base salary accounts for the majority of total comp** — overtime and benefits together make up a smaller but non-trivial share of total payroll spend.
- **A small number of job titles account for a disproportionate share of total overtime bills** — concentrated in roles with shift-based or 24/7 operational requirements (e.g. public safety, transit).
- **Zero-value records exist in several pay columns** — flagged and documented as likely terminated or part-year employees rather than data errors.

---

## SQL Concepts Used

- Aggregate functions: `SUM`, `AVG`, `MIN`, `MAX`, `COUNT`, `STDDEV`
- Window functions: `LAG() OVER (PARTITION BY ... ORDER BY ...)`
- Conditional aggregation: `CASE WHEN` with `SUM` for null/zero auditing
- Subqueries: inline `SELECT` for dynamic comparisons and percentile calculations
- `NULLIF` for safe division
- `HAVING` vs `WHERE` distinction for group-level vs row-level filtering
- `ROUND`, `LIMIT`, `OFFSET` for output control

---

## File Structure

```
sf-compensation-analysis/
│
├── sf_compensation_analysis.sql   # All queries, organized by analysis section
└── README.md
```

---

## Notes on Dataset Limitations

- No dedicated department column — `JobTitle` is used as the grouping proxy throughout.
- Some pay columns contain `0` values for part-year or terminated employees — retained in the dataset but noted where they affect percentage calculations.
- Dataset covers 2011–2014 only; trend analysis is limited to this 4-year window.
