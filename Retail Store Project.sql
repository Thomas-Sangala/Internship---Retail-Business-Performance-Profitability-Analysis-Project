create database retail ;
use retail ;

-- In this dataset we doesn’t have a cost column(COGS), so for all categories we assumed different ratio.
-- In our formula we assumed
-- We’ll use these ratios:
-- Groceries: 0.15,      # groceries usually low margin
-- Electronics: 0.40,    # electronics high margin
-- Furniture: 0.35,      # moderate-high
-- Clothing: 0.30,       # moderate
-- Toys: 0.25            # lower-mid
-- This dataset dont have any null values 

DESCRIBE retail_store_inventory;

SHOW COLUMNS FROM retail_store_inventory;

SELECT 
    Category,
    ROUND(SUM(`Units Sold` * Price * (1 - Discount/100)), 2) AS Total_Revenue,
    ROUND(SUM(
        (`Units Sold` * Price * (1 - Discount/100)) *
        CASE 
            WHEN Category = 'Groceries' THEN 0.15
            WHEN Category = 'Electronics' THEN 0.40
            WHEN Category = 'Furniture' THEN 0.35
            WHEN Category = 'Clothing' THEN 0.30
            WHEN Category = 'Toys' THEN 0.25
            ELSE 0.30
        END
    ), 2) AS Total_Profit,
    ROUND(
        SUM(
            (`Units Sold` * Price * (1 - Discount/100)) *
            CASE 
                WHEN Category = 'Groceries' THEN 0.15
                WHEN Category = 'Electronics' THEN 0.40
                WHEN Category = 'Furniture' THEN 0.35
                WHEN Category = 'Clothing' THEN 0.30
                WHEN Category = 'Toys' THEN 0.25
                ELSE 0.30
            END
        ) / NULLIF(SUM(`Units Sold` * Price * (1 - Discount/100)),0) * 100,
        2
    ) AS Profit_Margin_Percent
FROM retail_store_inventory
GROUP BY Category
ORDER BY Profit_Margin_Percent ASC;



