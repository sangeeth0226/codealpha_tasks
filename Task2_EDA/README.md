# Task 2: Exploratory Data Analysis (EDA) — AI Job Impact & Automation Risk

**Internship:** CodeAlpha Data Analytics Internship (Dec 10, 2026 – Jan 10, 2027)  
**Intern:** Mari Sangeeth S | **Student ID:** `CA/DF1/450470`  
**Tools Used:** MySQL 8.0 (`MySQL Workbench`), CSV Dataset, SQL

---

## Project Overview
This project performs **Exploratory Data Analysis (EDA)** on an AI Job Impact & Automation Risk dataset containing **60 clean job roles across 11 industries** (cleaned from 63 raw records covering 2024–2027) to understand how AI adoption impacts job status, salary bands, experience levels, and automation risk.

## Files in This Folder
* `01_data_setup_cleaning.sql` — Database creation (`ai_job_impact`), table schema, and data cleaning scripts.
* `02_eda_queries.sql` — Core SQL EDA queries for trends, risk tiers, industry breakdowns, and top at-risk roles.
* `clean_data.csv` — Final cleaned dataset (60 records).
* **Query Output Screenshots:**
  * `01_overview.png` — Dataset overview & summary counts
  * `02_job_status.png` — Breakdown by job status
  * `03_industry_risk.png` — Average automation risk by industry
  * `04_risk_tier.png` — Distribution across risk tiers
  * `05_top5_risky_roles.png` — Top 5 roles with highest automation risk
  * `06_experience_level.png` — Impact & risk across experience levels

---

## Query Outputs

### 1. Dataset Overview
![Dataset Overview](01_overview.png)

### 2. Job Status Distribution
![Job Status](02_job_status.png)

### 3. Industry-wise Automation Risk
![Industry Risk](03_industry_risk.png)

### 4. Risk Tier Breakdown
![Risk Tier](04_risk_tier.png)

### 5. Top 5 Highest Risk Roles
![Top 5 Risky Roles](05_top5_risky_roles.png)

### 6. Experience Level Analysis
![Experience Level](06_experience_level.png)

---

## How to Run
1. Open **MySQL Workbench** and connect to your local MySQL 8.0 server.
2. Run `01_data_setup_cleaning.sql` to create the `ai_job_impact` database and `Clean_Data` table, then import `clean_data.csv`.
3. Execute `02_eda_queries.sql` to reproduce all EDA outputs shown above.

