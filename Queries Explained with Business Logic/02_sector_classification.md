
# Query: Sector Classification

**Business Rule**

Sectors are classified to identify which industries are most promising.
The classification is based on total sales and average revenue per opportunity.
This segmentation helps focus efforts on sectors that are either **Volume Driven**, **Value Driven** and **Regular**.

**Query Explanation**

1. **Quartiles are computed** for total sales and average sales per opportunity to set thresholds. 
2. **Rules applied**:  
    * Volume Driven Sector → sectors with high total sales but lower-than-top average deal value.

    * Value Driven Sector → sectors with high average deal value but moderate or lower total sales.

    * Regular Sector → all other sectors that do not meet the above criteria.

3. **Filters** exclude sectors labeled “Unknown Sector.”  

4. **Classification** uses 75th percentiles as thresholds, following the view logic.

## SQL
```sql
CREATE OR REPLACE VIEW sector_classification AS (
WITH quartiles AS (
    SELECT
        percentile_cont(0.75) WITHIN GROUP (ORDER BY total_sales) AS sales_p75,
        percentile_cont(0.75) WITHIN GROUP (ORDER BY avg_sales_per_opportunity) AS val_p75
    FROM sector_stats
)
SELECT
    s.company_sector,
    s.total_sales,
    s.total_opportunities,
    s.avg_sales_per_opportunity,
    CASE
        WHEN s.total_sales >= q.sales_p75 
             AND s.avg_sales_per_opportunity >= q.val_p75 THEN 'High Performing Sector'
        WHEN s.total_sales >= q.sales_p75 
             AND s.avg_sales_per_opportunity < q.val_p75 THEN 'Volume Driven Sector'
        WHEN s.avg_sales_per_opportunity >= q.val_p75
             AND s.total_sales < q.sales_p75 THEN 'Value Driven Sector'
        ELSE 'Regular Sector'
    END AS sector_type
FROM sector_stats s
CROSS JOIN quartiles q
ORDER BY s.total_sales DESC
);
```


