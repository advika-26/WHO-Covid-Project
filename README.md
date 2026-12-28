# Health Data Projects: COVID-19 Trials and Life Expectancy

Two projects using public health data, Excel and SQL.

1. [COVID-19 clinical trials](#1-covid-19-clinical-trials): what was tested, by whom, and at what stage?
2. [Life expectancy](#2-life-expectancy-in-2019): how does it differ between countries?

---

## 1. COVID-19 clinical trials

I analysed 8,132 COVID-19 trials from [ClinicalTrials.gov](https://clinicaltrials.gov/).

### What I did

- **Cleaned the data in Excel:** fixed entry errors, removed columns I did not need, and separated cells that held several values.
- **Kept missing data visible:** labelled missing phases and treatments as "Unknown" instead of deleting those trials.
- **Asked 5 questions with SQL:** [see the queries](covid/covid_sql_queries.sql).

### Main findings

- **Phase 2 was the most common recorded phase,** with 907 trials, followed by Phase 3 with 623.
- **Many trials have no useful phase.** 3,547 are "Unknown" and 1,816 are "Not Applicable". Studies that only observe people do not have a phase.
- **The United States had the most trials (1,780),** about twice as many as France (894).
- **2,660 trials were completed** and 2,563 were still recruiting when the data was downloaded.
- **Industry alone funded 1,069 trials (13%).** Most of the rest are marked "Other", which covers groups such as universities and hospitals.
- **Hydroxychloroquine was the most tested drug,** counting the main treatment listed for each trial.

![Treemap of the most common COVID-19 trial treatments. The largest group is Unknown.](covid/covid_trial_treemap.png)

### Limits

- The treatment chart uses one main treatment per trial, so trials testing several treatments are simplified.
- Average trial size is affected by a few very large studies. Observational studies average 68,135 people and interventional studies 11,522, so these averages do not describe a typical trial.
- 1,596 trials are grouped under the country "Other".

<details>
<summary>See the SQL results</summary>

These screenshots show the original results. Queries 2 and 4 include one extra row holding the column heading. The queries in this repository now leave that row out.

**Countries with the most trials**

![Query 1 result: trials by country](covid/query_1.png)

**Trials by phase**

![Query 2 result: trials by phase](covid/query_2.png)

**Trials by status**

![Query 3 result: trials by status](covid/query_3.png)

**Average enrollment by study type**

![Query 4 result: average enrollment by study type](covid/query_4.png)

**Trials by funder**

![Query 5 result: trials by funder](covid/query_5.png)

</details>

---

## 2. Life expectancy in 2019

I compared 183 countries using World Health Organization data (World Health Statistics 2020).

### What I did

- **Cleaned the data in Excel:** fixed number formats, removed repeated columns and renamed headings.
- **Built a pivot table and chart** of the 10 countries with the highest life expectancy. [Download the workbook](life-expectancy/life_expectancy_cleaned.xlsx).

### Main findings

- **Highest:** Japan, at 84.26 years.
- **Lowest:** Lesotho, at 50.75 years.
- **Average across countries:** 72.5 years. Each country counts equally, whatever its population.
- **Women lived longer than men in 181 of 183 countries.** The two exceptions in this data are Afghanistan and Qatar.

![Bar chart of the 10 countries with the highest life expectancy in 2019, led by Japan](life-expectancy/top10_life_expectancy.png)

The chart axis starts at 81.5 years, so the gaps between countries look bigger than they are.

### Data note

The workbook has one row for Canada dated 1920, which looks like an error in the data. It does not affect the 2019 results.

---

## Tools

- **SQL (SQLite):** filtering, grouping, counts and averages
- **Excel:** data cleaning, pivot tables and charts

I used Claude, an AI tool, to help check and correct this page in December 2026.
