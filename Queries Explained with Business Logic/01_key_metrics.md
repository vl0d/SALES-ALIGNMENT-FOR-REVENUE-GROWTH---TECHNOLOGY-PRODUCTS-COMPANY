# Query: Key Metrics of our Company

## 1. General Overview

**Business Rules:**


This query generates high-level KPIs for the sales organization.
It provides a snapshot of performance across agents, managers, companies, sectors, and products, tracking scale, revenue contribution, and efficiency.
It excludes incomplete or invalid data (e.g., “Unknown Company” or “Unknown Sector”) and deals with zero or null revenue.

**SQL Query:**
```sql
CREATE OR REPLACE VIEW key_metrics AS (
SELECT
    COUNT(DISTINCT sales_agent)      AS total_agents,
    COUNT(DISTINCT sales_manager)    AS total_managers,
    COUNT(DISTINCT company_name)     AS total_companies,
    COUNT(DISTINCT company_sector)   AS total_sectors,
    COUNT(DISTINCT product_name)     AS total_products,
    COUNT(DISTINCT product_series)   AS total_product_series,
    COUNT(opportunity_id)            AS total_opportunities,
    ROUND(AVG(close_value), 2)       AS avg_revenue_per_opportunity,
    MIN(close_value)                 AS min_revenue_per_opportunity,
    MAX(close_value)                 AS max_revenue_per_opportunity,
    SUM(close_value)                 AS total_revenue,
    ROUND(SUM(close_value) / NULLIF(COUNT(DISTINCT sales_agent), 0), 2) AS avg_revenue_per_agent,
    ROUND(SUM(close_value) / NULLIF(COUNT(DISTINCT sales_manager), 0), 2) AS avg_revenue_per_manager,
    ROUND(SUM(close_value) / NULLIF(COUNT(DISTINCT company_name), 0), 2) AS avg_revenue_per_company,
    ROUND(AVG(close_date - engage_date), 0) AS avg_days_per_opportunity,
    MIN(close_date - engage_date)           AS min_days_per_opportunity,
    MAX(close_date - engage_date)           AS max_days_per_opportunity
FROM final_table
WHERE company_name   <> 'Unknown Company'
  AND company_sector <> 'Unknown Sector'
  AND close_value    > 0
  AND close_date IS NOT NULL
);
```

**Query Explanation:**

1. **Unique entity counts** → number of sales agents, managers, companies, sectors, products, and product series. 
2. **Opportunity metrics** → total opportunities, and average/min/max revenue per opportunity. 
3. **Revenue metrics** → total revenue, plus revenue per agent, manager, and company.  
4. **Efficiency metrics** → average/min/max number of days from engagement to closing. 
5. **Filters** → excludes unknown companies/sectors, removes zero revenue deals, requires valid close dates.


## 2. Sector-Level Performance

**Purpose:**
Evaluate the performance of each company sector to identify high-value or high-opportunity sectors for agent and manager assignment.

**Business Rules:**

* Excludes unknown companies and sectors.
* Aggregates metrics at the sector level.
* Calculates:

  * Total sales per sector.
  * Total number of opportunities per sector.
  * Count of unique companies per sector.
  * Average sales per opportunity per sector.

**SQL Query:**

```sql
CREATE OR REPLACE VIEW sector_stats AS (
SELECT
    company_sector,
    SUM(close_value) AS total_sales,
    COUNT(opportunity_id) AS total_opportunities,
    COUNT(DISTINCT company_name) AS total_companies,
    ROUND(SUM(close_value) / NULLIF(COUNT(opportunity_id), 0), 2) AS avg_sales_per_opportunity
FROM final_table
WHERE company_name <> 'Unknown Company'
  AND company_sector <> 'Unknown Sector'
  AND close_value IS NOT NULL
  AND close_value <> 0
GROUP BY company_sector
);
```

**Query Explanation:**

* Aggregates total sales and counts opportunities for each sector.
* `COUNT(DISTINCT company_name)` ensures unique company counts per sector.
* Average sales per opportunity is computed while preventing division by zero(`NULLIF`).
* Results help prioritize sectors for revenue optimization.



## 3. Monthly Trends Analysis

**Purpose:**
Analyze opportunities and revenue over time, including win/loss patterns, to identify trends and measure efficiency.

**Business Rules:**

* Excludes unknown companies and sectors.
* Only considers opportunities with a valid engagement date.
* Aggregates data by month of engagement.
* Calculates:

  * Total opportunities per month.
  * Total revenue per month.
  * Average revenue per opportunity.
  * Average days to close opportunities.
  * Total won and lost opportunities.

**SQL Query:**

```sql
CREATE OR REPLACE VIEW evolution_over_time AS (
SELECT
    to_char(date_trunc('month', engage_date), 'Month YYYY') AS engage_month,
    COUNT(opportunity_id) AS total_opportunities,
    SUM(close_value) AS total_revenue,
    ROUND(AVG(close_value), 2) AS avg_revenue_per_opportunity,
    ROUND(AVG(close_date - engage_date), 0) AS avg_days_to_close,
    COUNT(DISTINCT CASE WHEN deal_stage = 'Won' THEN opportunity_id END) AS total_won_opportunities,
    COUNT(DISTINCT CASE WHEN deal_stage = 'Lost' THEN opportunity_id END) AS total_lost_opportunities
FROM final_table
WHERE company_name <> 'Unknown Company'
  AND company_sector <> 'Unknown Sector'
  AND engage_date IS NOT NULL
GROUP BY date_trunc('month', engage_date)
ORDER BY date_trunc('month', engage_date)
);
```

**Query Explanation:**

* `date_trunc('month', engage_date)` standardizes all opportunities to the same month for grouping.
* Conditional aggregation (`CASE WHEN`) separates won and lost opportunities.
* `AVG(close_date - engage_date)` calculates average deal closure time.
* Aggregation functions summarize revenue and counts per month.
---

