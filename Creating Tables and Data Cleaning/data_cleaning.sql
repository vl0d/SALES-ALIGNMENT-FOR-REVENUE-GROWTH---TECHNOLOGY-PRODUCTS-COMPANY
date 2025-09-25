/* 
DATA CLEANING AND PREPARATION

Before analyzing the data in depth, we clean and standardize it. 
The following steps were applied to each table:

1. accounts
    - Rename 'account' column to 'company_name'.
    - Capitalize 'sector' values.
    - Replace NULL in 'subsidiary_of' with 'No Subsidiary'.

2. products
    - Rename 'sales_priece' column to 'sales_price_usd'.

3. sales_pipeline
    - Remove duplicates.
    - Replace NULL 'account' with 'Unknown Company'.
    - Replace NULL 'close_date' with 'Not Closed', leave 'close_value' as NULL.

The cleaned and transformed data is stored in a new table called 'final_table'.
*/


-- Create the cleaned and consolidated table
CREATE TABLE final_table AS (
    SELECT
        sp.opportunity_id,
        sp.sales_agent,
        st.manager AS sales_manager,

        -- Company details
        CASE 
            WHEN a.account IS NULL THEN 'Unknown Company'
            ELSE a.account
        END AS company_name,
        CASE 
            WHEN a.sector IS NULL THEN 'Unknown Sector'
            ELSE INITCAP(a.sector)
        END AS company_sector,
        a.employees AS company_employees,
        COALESCE(TO_CHAR(a.employees, 'FM999999.00'), 'Unknown') AS company_employees_cleaned,
        a.revenue AS company_revenue,
        COALESCE(TO_CHAR(a.revenue, 'FM999999.00'), 'Unknown') AS company_revenue_cleaned,
        CASE 
            WHEN a.subsidiary_of IS NULL THEN 'No Subsidiary'
            ELSE INITCAP(a.subsidiary_of)
        END AS company_subsidiary,
        a.year_established AS company_year_established,
        COALESCE(TO_CHAR(a.year_established, 'FM999999.00'), 'Unknown') AS company_year_established_cleaned,

        -- Product details
        CASE
            WHEN sp.product = 'GTXPro' THEN 'GTX Pro'
            ELSE sp.product
        END AS product_name,
        p.series AS product_series,
        p.sales_price AS product_price,

        -- Opportunity details
        sp.deal_stage,
        sp.engage_date,
        sp.close_date,
        COALESCE(TO_CHAR(sp.close_date, 'YYYY-MM-DD'), 'Not Closed') AS close_date_cleaned,
        sp.close_value

    FROM sales_pipeline sp
    LEFT JOIN sales_teams st ON sp.sales_agent = st.sales_agent
    LEFT JOIN accounts a ON sp.account = a.account
    LEFT JOIN products p ON sp.product = p.product
);

-- Preview the cleaned table
SELECT *
FROM final_table;
