-- Superstore Sales Analysis (MySQL)
-- Step 1: Create database and table

CREATE DATABASE IF NOT EXISTS superstore_db;
USE superstore_db;

CREATE TABLE superstore (
    ship_mode VARCHAR(30),
    segment VARCHAR(30),
    country VARCHAR(30),
    city VARCHAR(50),
    state VARCHAR(50),
    postal_code VARCHAR(10),
    region VARCHAR(20),
    category VARCHAR(30),
    sub_category VARCHAR(30),
    sales DECIMAL(10,4),
    quantity INT,
    discount DECIMAL(4,2),
    profit DECIMAL(10,4)
);

-- Step 2: Import the CSV using Table Data Import Wizard
-- Check: SELECT COUNT(*) FROM superstore;  -- should return 9994

-- Step 3: Analysis queries

USE superstore_db;

-- Query 1: Region-wise sales and profit
SELECT region,
       ROUND(SUM(sales), 0) AS total_sales,
       ROUND(SUM(profit), 0) AS total_profit,
       ROUND(SUM(profit) / SUM(sales) * 100, 1) AS profit_margin_pct
FROM superstore
GROUP BY region
ORDER BY total_profit DESC;

-- Query 2: Sub-category wise sales and profit (loss-making at top)
SELECT category,
       sub_category,
       ROUND(SUM(sales), 0) AS total_sales,
       ROUND(SUM(profit), 0) AS total_profit
FROM superstore
GROUP BY category, sub_category
ORDER BY total_profit ASC;

-- Query 3: Discount bucket vs profit
SELECT CASE
         WHEN discount = 0 THEN '1. No discount'
         WHEN discount <= 0.2 THEN '2. Up to 20%'
         WHEN discount <= 0.4 THEN '3. 21-40%'
         ELSE '4. Above 40%'
       END AS discount_bucket,
       COUNT(*) AS orders,
       ROUND(SUM(sales), 0) AS total_sales,
       ROUND(SUM(profit), 0) AS total_profit
FROM superstore
GROUP BY discount_bucket
ORDER BY discount_bucket;

-- Query 4: Rank sub-categories by profit within each category
SELECT category,
       sub_category,
       ROUND(SUM(profit), 0) AS total_profit,
       RANK() OVER (PARTITION BY category ORDER BY SUM(profit) DESC) AS rank_in_category
FROM superstore
GROUP BY category, sub_category
ORDER BY category, rank_in_category;

-- Query 5: Top 5 and bottom 5 states by profit
SELECT state, total_profit, group_name
FROM (
    SELECT state,
           ROUND(SUM(profit), 0) AS total_profit,
           RANK() OVER (ORDER BY SUM(profit) DESC) AS rnk_desc,
           RANK() OVER (ORDER BY SUM(profit) ASC) AS rnk_asc,
           CASE WHEN RANK() OVER (ORDER BY SUM(profit) DESC) <= 5 THEN 'Top 5'
                ELSE 'Bottom 5' END AS group_name
    FROM superstore
    GROUP BY state
) t
WHERE rnk_desc <= 5 OR rnk_asc <= 5
ORDER BY total_profit DESC;