
# Query: Final Assignments

**Business Rule**

This query combines sector, agent, and product classifications to recommend product assignments for agents.
It ensures that high-performing or appropriately specialized agents focus on products and sectors where they can generate the most impact.

**Query Explanation**
1. **Combines** agent type, product type, and sector type.
2. **Only includes**:
  
    * Agents: High Performing, Volume Driven, or Value Driven.

    * Products: High Performing, High Selling, or High Demand.

3. **Ensures** agent and sector **alignment** for assignments.
4. **Excludes** → regular products and regular agents to focus on high-impact assignments. 

## SQL
```sql
CREATE OR REPLACE VIEW final_assigments AS (
SELECT DISTINCT
    p.company_sector,
    s.sector_type,
    p.sales_agent,
    a.agent_type,
    p.product_name,
    p.product_type
FROM product_performance_by_product_name_and_sector p
JOIN sector_classification s
  ON p.company_sector = s.company_sector
JOIN agent_classification a
  ON p.sales_agent = a.sales_agent
 AND p.company_sector = a.company_sector
WHERE p.product_type IN ('High Performing Product','High Demand Product','High Selling Product')
  AND a.agent_type IN ('Volume Driven Agent', 'Value Driven Agent', 'High Performing Agent')
ORDER BY p.company_sector, p.sales_agent, p.product_name
);
```