
# Query: Value Driven Sector Assignments

**Business Rule**

This query filters the final assignments for Value Driven Sectors.
It ensures that only agents specialized in handling high-value opportunities are assigned to products in these sectors.

**Query Explanation**

1. **Filters** final assignments to:

    * Sector type = **Value Driven Sector**

    * Agent type = **Value Driven or High Performing**
2. **Ensures** that only appropriate agents focus on value-driven sectors.

## SQL
```sql
CREATE OR REPLACE VIEW value_driven_sectors AS (
SELECT
    company_sector,
    sector_type,
    sales_agent,
    agent_type,
    product_name,
    product_type
FROM final_assigments
WHERE sector_type = 'Value Driven Sector'
  AND agent_type IN ('Value Driven Agent', 'High Performing Agent')
);
```