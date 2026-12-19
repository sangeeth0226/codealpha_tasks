USE ai_job_impact;

-- 1. Basic Overview (Total Roles, Industries, Overall Risk & Salary)
SELECT 
    COUNT(*) AS total_roles,
    COUNT(DISTINCT industry) AS total_industries,
    ROUND(AVG(automation_risk_pct), 2) AS avg_automation_risk,
    ROUND(AVG(median_salary), 0) AS avg_median_salary
FROM clean_data;

-- 2. Job Status Analysis (Increasing vs. Decreasing)
SELECT 
    status,
    COUNT(*) AS role_count,
    ROUND(AVG(automation_risk_pct), 2) AS avg_risk_pct,
    ROUND(AVG(median_salary), 0) AS avg_salary
FROM clean_data
GROUP BY status
ORDER BY avg_risk_pct DESC;

-- 3. Industry-wise Risk Ranking (11 Industries)
SELECT 
    industry,
    COUNT(*) AS total_roles,
    ROUND(AVG(automation_risk_pct), 2) AS avg_risk_pct,
    MIN(automation_risk_pct) AS min_risk,
    MAX(automation_risk_pct) AS max_risk
FROM clean_data
GROUP BY industry
ORDER BY avg_risk_pct DESC;

-- 4. Risk Tier Breakdown (High vs. Moderate vs. Low)
SELECT 
    risk_tier,
    COUNT(*) AS role_count,
    ROUND(AVG(automation_risk_pct), 2) AS avg_risk_pct,
    ROUND(AVG(median_salary), 0) AS avg_salary
FROM clean_data
GROUP BY risk_tier
ORDER BY avg_risk_pct DESC;

-- 5. Top 5 Highest Automation Risk Roles
SELECT 
    role_id,
    job_title,
    industry,
    experience,
    automation_risk_pct,
    median_salary,
    status
FROM clean_data
ORDER BY automation_risk_pct DESC
LIMIT 5;

-- 6. Experience Level vs. Automation Risk
SELECT 
    experience,
    COUNT(*) AS role_count,
    ROUND(AVG(automation_risk_pct), 2) AS avg_risk_pct,
    ROUND(AVG(median_salary), 0) AS avg_salary
FROM clean_data
GROUP BY experience
ORDER BY avg_risk_pct DESC;
