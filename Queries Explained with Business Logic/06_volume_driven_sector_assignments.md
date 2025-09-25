
# Query: Volume Driven Sector Assignments

**Business Rule**

This query filters the final assignments for Volume Driven Sectors.
It ensures that only agents specialized in handling high-volume opportunities are assigned to products in these sectors.

**Query Explanation**

1. **Filters** final assignments to:

    * Sector type = **Volume Driven Sector**

    * Agent type = **Volume Driven or High Performing**
2. **Ensures** that only appropriate agents focus on volume-driven sectors.

## SQL
```sql
CREATE OR REPLACE VIEW volume_driven_sectors AS (
SELECT
    company_sector,
    sector_type,
    sales_agent,
    agent_type,
    product_name,
    product_type
FROM final_assigments
WHERE sector_type = 'Volume Driven Sector'
  AND agent_type IN ('Volume Driven Agent', 'High Performing Agent')
);
```