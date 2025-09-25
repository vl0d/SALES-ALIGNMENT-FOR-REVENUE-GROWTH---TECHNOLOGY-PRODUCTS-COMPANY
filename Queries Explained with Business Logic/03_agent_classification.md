# Query: Agent Classification

**Business Rule**

This query classifies sales agents within key sectors based on their sales performance.
It identifies which agents are best suited to handle high-value or high-volume opportunities.
The classification helps assign the right agents to the right companies and products.

**Query Explanation**
1. **Target sectors** → only include sectors classified as Volume Driven, Value Driven, or High Performing. 
2. **Agent stats** → aggregates total sales, total opportunities, and average sales per opportunity per agent and sector.
3. **Quartiles computed per sector** for total sales and average deal value to establish thresholds.
4. **Rules applied**:  
    * High Performing Agent → strong across both total sales and average deal value.

    * Volume Driven Agent → many opportunities but lower average deal value.

    * Value Driven Agent → fewer opportunities but high average deal value.

    * Regular Agent → all others.  

5. **Excludes** → agents without closed deals ```(close_value = 0)```.  

## SQL
```sql
CREATE OR REPLACE VIEW agent_classification AS (
WITH target_sectors AS (
    SELECT company_sector
    FROM sector_classification
    WHERE sector_type IN ('Volume Driven Sector', 'Value Driven Sector', 'High Performing Sector')
),
agent_stats AS (
    SELECT
        f.company_sector,
        f.sales_agent,
        SUM(f.close_value) AS total_sales,
        COUNT(f.opportunity_id) AS total_opportunities,
        ROUND(SUM(f.close_value) / NULLIF(COUNT(f.opportunity_id), 0), 2) AS avg_sales_per_opportunity
    FROM final_table f
    INNER JOIN target_sectors ts ON f.company_sector = ts.company_sector
    WHERE f.close_value > 0
    GROUP BY f.company_sector, f.sales_agent
),
sector_quartiles AS (
    SELECT
        company_sector,
        percentile_cont(0.75) WITHIN GROUP (ORDER BY total_sales) AS sales_p75,
        percentile_cont(0.75) WITHIN GROUP (ORDER BY avg_sales_per_opportunity) AS val_p75
    FROM agent_stats
    GROUP BY company_sector
)
SELECT
    a.company_sector,
    a.sales_agent,
    a.total_sales,
    a.total_opportunities,
    a.avg_sales_per_opportunity,
    CASE
        WHEN a.total_sales >= q.sales_p75 
             AND a.avg_sales_per_opportunity >= q.val_p75 THEN 'High Performing Agent'
        WHEN a.total_sales >= q.sales_p75 
             AND a.avg_sales_per_opportunity < q.val_p75 THEN 'Volume Driven Agent'
        WHEN a.avg_sales_per_opportunity >= q.val_p75
             AND a.total_sales < q.sales_p75 THEN 'Value Driven Agent'
        ELSE 'Regular Agent'
    END AS agent_type
FROM agent_stats a
INNER JOIN sector_quartiles q ON a.company_sector = q.company_sector
ORDER BY a.company_sector, a.total_sales DESC
);
```