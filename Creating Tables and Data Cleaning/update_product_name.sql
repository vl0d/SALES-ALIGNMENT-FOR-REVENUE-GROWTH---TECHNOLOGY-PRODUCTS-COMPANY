-- 1. Trim whitespace from product names in both tables

update products
set product = trim(product);

update sales_pipeline
set product = trim(product);

-- 2. Standardize product names (e.g., 'GTXPro' to 'GTX Pro')

UPDATE sales_pipeline
SET product = CASE
    WHEN product = 'GTXPro' THEN 'GTX Pro'
    ELSE product
END;

-- 3. Verify the changes by joining both tables and checking for consistency
select 
    sp.product,
    p.series,
    p.sales_price
from sales_pipeline sp
left join products p on sp.product = p.product

-- 4. Update 'Technolgy' to 'Technology'
UPDATE final_table
SET company_sector = 'Technology'
WHERE company_sector = 'Technolgy';
