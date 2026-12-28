-- ============================================================
-- COVID-19 Clinical Trials Analysis
-- Data source: ClinicalTrials.gov export, cleaned in Excel
-- Tool: SQLite (SQLiteOnline)
--
-- The file was imported without column names, so columns are called
-- c3, c9 and so on. The first row still holds the original headings.
-- Every query leaves that row out with: c12 != 'Study Type'
-- ============================================================


-- Query 1: Countries with the most COVID-19 trials
SELECT c15 AS Country, COUNT(*) AS Trial_Count
FROM covid_clean
WHERE c12 != 'Study Type' AND c15 != ''
GROUP BY c15
ORDER BY Trial_Count DESC
LIMIT 10;


-- Query 2: Most common trial phases
SELECT c9 AS Phase, COUNT(*) AS Trial_Count
FROM covid_clean
WHERE c12 != 'Study Type' AND c9 != ''
GROUP BY c9
ORDER BY Trial_Count DESC;


-- Query 3: Trial statuses
SELECT c3 AS Status, COUNT(*) AS Trial_Count
FROM covid_clean
WHERE c12 != 'Study Type' AND c3 != ''
GROUP BY c3
ORDER BY Trial_Count DESC;


-- Query 4: Average enrollment by study type
-- Trials with an enrollment of 0 are left out.
SELECT c12 AS Study_Type,
       COUNT(*) AS Trial_Count,
       ROUND(AVG(CAST(c10 AS REAL)), 0) AS Avg_Enrollment
FROM covid_clean
WHERE c12 != 'Study Type' AND c12 != '' AND c10 != '0'
GROUP BY c12
ORDER BY Avg_Enrollment DESC;


-- Query 5: Who funds the trials
SELECT c11 AS Funded_By, COUNT(*) AS Trial_Count
FROM covid_clean
WHERE c12 != 'Study Type' AND c11 != ''
GROUP BY c11
ORDER BY Trial_Count DESC
LIMIT 10;
