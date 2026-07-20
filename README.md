# Data Portfolio

Hi! I'm Advika, an incoming MSc Biotechnology and Business student at UCD Dublin.
I am building my data skills in Excel, SQL and Power BI.

---

# 🌍 WHO Global Life Expectancy Analysis

Analysis of the WHO World Health Statistics 2020 dataset, covering life expectancy trends across 180+ countries explored through Excel, SQL, and Power BI.

## Excel — Data Cleaning & Visualisation

**Skills:** Data cleaning, Pivot Tables, Data Visualisation

### What I did
- Cleaned raw WHO dataset fixed decimal formatting, removed redundant columns and renamed headers
- Built a pivot table to compare life expectancy across 180+ countries
- Created a bar chart of the top 10 countries by life expectancy in 2019

### Key Findings
- Japan had the highest life expectancy in 2019 at 84.26 years
- Lesotho had the lowest life expectancy in 2019
- Western European and East Asian countries dominate the top 10

![Top 10 Countries](life%20expectancy/top10_life_expectancy.png)

## SQL Analysis

**Tool:** SQLite via DB Fiddle  
**Skills:** SELECT, WHERE, ORDER BY, AVG, COUNT, ROUND

### Queries Written
- Ranked all countries by life expectancy
- Filtered countries with life expectancy below 60
- Calculated average life expectancy for high performing countries

### Key Findings
- Japan highest at 84.26 years
- Lesotho and Nigeria below 60 years
- 12 out of 17 countries exceed 75 years with an average of 80.48

[View SQL Fiddle here](https://www.db-fiddle.com/f/r5D2GmUBCvic9JRogpg3bU/2)

## Power BI Dashboard

**Skills:** Data visualisation, Filtering, Clustered bar charts, Card visuals

### What I did
- Loaded cleaned WHO dataset into Power BI
- Built a bar chart ranking countries by life expectancy in 2019
- Built a clustered bar chart comparing Male vs Female life expectancy
- Added a card showing global average life expectancy of 70.25 years

### Key Findings
- Japan has the highest life expectancy in 2019
- Women outlive men in every single country in the dataset
- Global average life expectancy is 70.25 years

![Power BI Dashboard](life%20expectancy/image_2026-06-23_161711465.png)

---

# 🦠 COVID-19 Clinical Trials Analysis

Analysis of 8,133 real COVID-19 clinical trials sourced from ClinicalTrials.gov explored through Excel and SQL.

## Excel — Data Cleaning & Treemap Visualisation

**Data:** ClinicalTrials.gov 8,133 COVID-19 clinical trials  
**Skills:** Data cleaning, Pivot Tables, Treemap Visualisation

### What I did
- Cleaned 8,133 rows of real COVID-19 clinical trial data from ClinicalTrials.gov
- Removed irrelevant columns and fixed data entry errors across multiple columns
- Extracted primary interventions, conditions, sponsors and countries from messy multi-value cells
- Built a pivot table to identify the most trialled drugs and interventions
- Created a Treemap chart to visualise intervention frequency

### Key Findings
- Hydroxychloroquine was the most trialled drug with 75 trials
- Remdesivir, Ivermectin, Tocilizumab and Favipiravir featured heavily
- Convalescent Plasma was the most common biological intervention
- Large number of trials had unknown interventions showing the rushed nature of early COVID research

![COVID Treemap](covid/Covid%20trial%20treemap.png)

## SQL Analysis

**Tool:** SQLite via SQLiteOnline  
**Skills:** SELECT, COUNT, GROUP BY, ORDER BY, AVG, CAST, WHERE

### Questions I answered with SQL
1. Which countries ran the most COVID-19 clinical trials?
2. Which trial phases were most common?
3. What was the breakdown of trial statuses?
4. Which study types had the highest average enrollment?
5. Which funding sources sponsored the most trials?

### Key Findings
- United States ran the most COVID trials (1,780) more than double France (894)
- Phase 2 was the most common trial phase (907 trials)
- More trials were Completed (2,660) than still Recruiting (2,563)
- Observational studies had far larger average enrollment (68,135) than Interventional (11,522)
- Only 13% of trials were directly funded by Industry most funded by hospitals and universities

**Query 1 — Countries with Most COVID-19 Trials**
![Query 1 - Countries](covid/Query%201%20SQL.png)

**Query 2 — Most Common Trial Phases**
![Query 2 - Phases](covid/Query%202%20SQL.png)

**Query 3 — Trial Status Breakdown**
![Query 3 - Status](covid/Query%203%20SQL.png)

**Query 4 — Average Enrollment by Study Type**
![Query 4 - Enrollment](covid/Query%204%20SQL.png)

**Query 5 — Funding Sources**
![Query 5 - Funding](covid/Query%205%20SQL.png)
---

*More projects coming soon SQL and Power BI*
