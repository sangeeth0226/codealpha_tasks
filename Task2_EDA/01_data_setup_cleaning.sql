USE ai_job_impact;

SET SQL_SAFE_UPDATES = 0;

-- Delete the 1 extra blank row (row 61)
DELETE FROM clean_data WHERE median_salary = '' OR role_id = '';

-- Now convert median_salary to INT cleanly
ALTER TABLE clean_data MODIFY median_salary INT;

SET SQL_SAFE_UPDATES = 1;

-- Verify: exact-ah 60 rows varanum!
SELECT COUNT(*) AS total_rows FROM clean_data;
SELECT role_id, job_title, industry, status, automation_risk_pct, median_salary 
FROM clean_data 
LIMIT 5;
