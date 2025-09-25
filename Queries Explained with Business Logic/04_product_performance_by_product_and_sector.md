
# Query: Product Performance by Product and Sector

**Business Rule**

This query classifies products sold by agents in key sectors.
The classification helps identify High Performing, High Selling, and High Demand products.
It ensures that agents focus on the products that generate the most revenue or demand in their sector.

**Query Explanation**

1. **Target sectors** → only include sectors classified as Volume Driven or Value Driven.
2. **Product stats per sector** → aggregates total sales and total opportunities per product, per agent, per sector.
3. **Percentiles computed** → 50th and 75th percentiles of total sales and opportunities per product.
4. **Rules applied**:  

    * High Performing Product → top revenue and top opportunity products.

    * High Selling Product → high total sales products.

    * High Demand Product → products with top opportunity count.

    * Regular Product → low activity products or below thresholds. 
5. **Filters** → excludes unknown products, unknown companies/sectors, and zero revenue deals. 

## SQL
```sql
CREATE OR REPLACE VIEW product_performance_by_product_name_and_sector AS (
WITH target_sectors AS (
    SELECT company_sector, sector_type
    FROM sector_classification
    WHERE sector_type IN ('Volume Driven Sector', 'Value Driven Sector')
),
product_agent_stats AS (
    SELECT
        f.company_sector,
        MAX(sector_type) AS sector_type,
        f.sales_agent,
        f.product_name,
        SUM(f.close_value) AS total_sales,
        COUNT(DISTINCT f.opportunity_id) AS total_opportunities
    FROM final_table f
    INNER JOIN target_sectors t ON f.company_sector = t.company_sector
    WHERE f.product_name <> 'Unknown Product'
      AND f.company_name <> 'Unknown Company'
      AND f.company_sector <> 'Unknown Sector'
      AND f.close_value > 0
    GROUP BY f.company_sector, f.sales_agent, f.product_name
),
product_sector_thresholds AS (
    SELECT
        company_sector,
        product_name,
        percentile_cont(0.50) WITHIN GROUP (ORDER BY total_sales) AS sales_p50,
        percentile_cont(0.50) WITHIN GROUP (ORDER BY total_opportunities) AS opp_p50,
        percentile_cont(0.75) WITHIN GROUP (ORDER BY total_sales) AS sales_p75,
        percentile_cont(0.75) WITHIN GROUP (ORDER BY total_opportunities) AS opp_p75
    FROM product_agent_stats
    GROUP BY company_sector, product_name
)
SELECT
    p.company_sector,
    p.sector_type,
    p.product_name,
    p.sales_agent,
    p.total_sales,
    p.total_opportunities,
    CASE
        WHEN p.total_opportunities <= 2 THEN 'Regular Product'
        WHEN p.total_sales >= t.sales_p75 AND p.total_opportunities >= t.opp_p75 THEN 'High Performing Product'
        WHEN p.total_opportunities >= t.opp_p75 THEN 'High Demand Product'
        WHEN p.total_sales >= t.sales_p50 THEN 'High Selling Product'
        ELSE 'Regular Product'
    END AS product_type
FROM product_agent_stats p
INNER JOIN product_sector_thresholds t
  ON p.company_sector = t.company_sector
 AND p.product_name = t.product_name
ORDER BY p.company_sector, p.product_name, p.sales_agent
);
```
