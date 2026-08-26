# HR Attrition Analytics

An end-to-end analysis of employee attrition using Python, Excel, SQL, and Power BI — identifying where attrition risk concentrates, what drives it, and which currently active employees are most at risk of leaving.

**Dataset:** IBM HR Analytics Employee Attrition Dataset (1,470 employees, 35 attributes) — Kaggle
**Tools:** Python (Pandas), Excel, MySQL, Power BI

---

## Dashboard Preview

### Overview
![Overview](06_dashboard_images/page1_overview.png)

### Drivers Deep-Dive
![Drivers Deep-Dive](06_dashboard_images/page2_drivers.png)

### Risk & Retention
![Risk & Retention](06_dashboard_images/page3_risk_retention.png)

---

## Business Problem

The company has an overall attrition rate of **16.12%**, costing an estimated **₹1.02 crore** in replacement costs (recruitment, onboarding, lost productivity — estimated at 9x monthly salary per departure). This project investigates *where* attrition is concentrated, *what* drives it, and produces an *actionable* list of currently active employees at highest risk of leaving.

## Approach

1. **Python** — Cleaned the dataset, engineered features (tenure buckets, income bands), and **validated candidate attrition drivers against actual data** before building any model — rather than assuming which factors matter, average values were compared between employees who left vs. stayed for each candidate variable.
2. **Excel** — Built pivot tables to cross-check Python's findings using a different tool, and surfaced a role-level finding (Sales Representative attrition) not visible at the department level.
3. **SQL (MySQL)** — Wrote 10 business-question queries, including window functions (`RANK()`) and a cost-of-attrition calculation by department.
4. **Power BI** — Built a 3-page interactive dashboard (Overview → Drivers → Risk & Retention) connecting all findings into one cohesive story, with a data-validated Attrition Risk Score driving an actionable retention watchlist.

Every key number was cross-checked across at least two tools (e.g., OverTime attrition rate of 30.53% matched independently in Python, Excel, and SQL) before being trusted.

---

## Key Findings

- **OverTime is the strongest attrition driver found**: employees working overtime leave at **30.53%**, nearly 3x the rate of those who don't (**10.44%**).
- **Attrition is concentrated in the lowest income quartile** — the Low income band shows a **29.27%** attrition rate, roughly 3x higher than the Mid-High/High bands (~10-11%), which are nearly identical to each other.
- **New employees are the highest flight risk** — employees with 0-2 years of tenure attrite at **29.82%**, dropping steadily to **8.13%** for employees with 10+ years.
- **Attrition is concentrated in specific roles, not just departments** — Sales Representatives attrite at **39.76%** (2.5x the company average), followed by Laboratory Technician (23.94%) and Human Resources role (23.08%). Other roles in the same departments are far more stable (e.g., Manager at 4.90%, Research Director at 2.50%).
- **Rate vs. cost tell different stories** — Sales has the highest attrition *rate*, but Research & Development has the highest total attrition *cost* (₹4.9M) due to its larger headcount, nearly matching Sales' cost (₹4.9M) despite a much lower rate. This means the "priority" department depends on whether the goal is % improvement or ₹ impact.
- **A custom Attrition Risk Score** was engineered using data-validated weights (OverTime, tenure, income, satisfaction, involvement — weighted by the size of the gap each showed between leavers and stayers) and confirmed to work cleanly: High Risk employees attrite at **32.55%**, Medium Risk at **11.25%**, Low Risk at **6.70%** — a clean, consistent gradient with no reversals.
- The Risk Score also surfaced a forward-looking signal: the current highest-risk *active* employees skew heavily toward **Research & Development** (Research Scientist, Laboratory Technician), even though R&D's historical attrition rate is comparatively low — suggesting this department may be entering a higher-risk period.

## Recommendations

1. **Fix overtime and role-specific pressure first.** Overtime is the single strongest driver found (30.53% vs. 10.44%), and it concentrates sharply in one role — Sales Representative (39.76%, 2.5x company average). Reviewing workload and quota structure specifically for this role, rather than Sales broadly, is the highest-leverage fix available.
2. **Target retention spend at the lowest income band and first two years of tenure**, not company-wide. Both show attrition risk 2-3x higher than the rest of the workforce (29.27% and 29.82% respectively) while other bands/tenure stages sit far lower — a targeted intervention will outperform a broad one here.
3. **Act on the Risk Score watchlist now, not after they leave.** The engineered Risk Score cleanly separates risk tiers (32.55% vs. 6.70% attrition between High and Low Risk) and currently flags ~10 active employees — concentrated in R&D's Research Scientist and Laboratory Technician roles — as high-risk before attrition happens, not after.

---

## Repository Structure

```
hr-attrition-analytics-ibm/
├── README.md
├── 1_data/
│   ├── 1_raw/                     # Original IBM HR dataset
│   └── 2_cleaned/                 # Cleaned, feature-engineered dataset
├── 2_python/
│   └── eda_and_cleaning.ipynb     # Data cleaning, validation, feature engineering, EDA
├── 3_excel/
│   └── attrition_pivots.xlsx      # Pivot table cross-checks + role-level analysis
├── 4_sql/
│   └── business_questions.sql     # 10 business-question queries (MySQL)
├── 5_powerbi/
│   └── hr_attrition_dashboard.pbix
└── 6_dashboard_images/            # Dashboard page screenshots
```

## How to Explore This Project

- **Python analysis:** open `2_python/eda_and_cleaning.ipynb` — includes the driver-validation step, feature engineering, and EDA charts
- **SQL queries:** `4_sql/business_questions.sql` — each query is preceded by the business question it answers
- **Power BI dashboard:** open `5_powerbi/hr_attrition_dashboard.pbix` in Power BI Desktop, or view the static screenshots above
