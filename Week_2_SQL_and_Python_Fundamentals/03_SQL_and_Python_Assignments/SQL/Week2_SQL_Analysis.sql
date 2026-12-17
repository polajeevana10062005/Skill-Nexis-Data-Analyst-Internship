-- =====================================================
-- WEEK 2: SQL AND PYTHON FUNDAMENTALS
-- Project: Sales Data Analysis
-- Database: DataAnalysisDB
-- Table: Sales
-- =====================================================


-- 1. CREATE DATABASE
-- Creates a new database to store our sales data.
-- Run this only once.

CREATE DATABASE DataAnalysisDB;


-- 2. SELECT DATABASE
-- Tells SQL Server to perform the following operations
-- inside the DataAnalysisDB database.

USE DataAnalysisDB;
GO


-- 3. CREATE TABLE
-- Creates the Sales table with columns matching our dataset.
-- Each column has an appropriate data type.

CREATE TABLE Sales (
    order_id INT,
    customer_name VARCHAR(100),
    order_date DATE,
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_name VARCHAR(150),
    quantity INT,
    unit_price INT,
    total_price INT,
    region VARCHAR(50)
);


-- 4. COUNT TOTAL RECORDS
-- Counts the total number of records in the Sales table.
-- Used to verify whether all 200 dataset records were imported.

SELECT COUNT(*) AS Total_Records
FROM Sales;


-- 5. VIEW SAMPLE RECORDS
-- Displays the first 10 records from the Sales table.
-- TOP 10 limits the number of records displayed.

SELECT TOP 10 *
FROM Sales;


-- 6. SELECT SPECIFIC COLUMNS
-- Retrieves only customer name, category, and total price.
-- Useful when we need only selected information.

SELECT
    customer_name,
    category,
    total_price
FROM Sales;


-- 7. FILTER DATA USING WHERE
-- Displays only orders belonging to the Electronics category.
-- WHERE filters records based on a given condition.

SELECT *
FROM Sales
WHERE category = 'Electronics';


-- 8. SORT DATA USING ORDER BY
-- Displays orders from highest to lowest total price.
-- DESC sorts the results in descending order.

SELECT
    order_id,
    customer_name,
    category,
    total_price
FROM Sales
ORDER BY total_price DESC;


-- 9. AGGREGATE FUNCTIONS
-- Calculates overall sales and summary statistics.
-- SUM   = Total sales amount
-- AVG   = Average order value
-- COUNT = Number of orders
-- MAX   = Highest order value
-- MIN   = Lowest order value

SELECT
    SUM(total_price) AS Total_Sales,
    AVG(total_price) AS Average_Order_Value,
    COUNT(*) AS Total_Orders,
    MAX(total_price) AS Highest_Order,
    MIN(total_price) AS Lowest_Order
FROM Sales;


-- 10. CATEGORY-WISE SALES ANALYSIS
-- Groups orders by category and calculates total sales
-- for each category.
-- GROUP BY combines records belonging to the same category.

SELECT
    category,
    SUM(total_price) AS Total_Sales
FROM Sales
GROUP BY category
ORDER BY Total_Sales DESC;


-- 11. REGION-WISE SALES ANALYSIS
-- Groups orders by region and calculates total sales
-- generated in each region.

SELECT
    region,
    SUM(total_price) AS Total_Sales
FROM Sales
GROUP BY region
ORDER BY Total_Sales DESC;


-- 12. REGION-WISE AND CATEGORY-WISE SALES
-- Groups data using both region and category.
-- Helps compare category performance across different regions.

SELECT
    region,
    category,
    SUM(total_price) AS Total_Sales
FROM Sales
GROUP BY region, category
ORDER BY region, Total_Sales DESC;


-- 13. FILTER GROUPED RESULTS USING HAVING
-- Displays only categories whose total sales exceed 600000.
-- HAVING filters grouped results after aggregation.
-- WHERE filters individual records before grouping.

SELECT
    category,
    SUM(total_price) AS Total_Sales
FROM Sales
GROUP BY category
HAVING SUM(total_price) > 600000
ORDER BY Total_Sales DESC;


-- 14. FILTER ORDERS BY DATE
-- Retrieves orders placed from January 1, 2025,
-- through June 30, 2025.
-- The less-than July 1 condition includes all dates in June.

SELECT *
FROM Sales
WHERE order_date >= '2025-01-01'
  AND order_date < '2025-07-01'
ORDER BY order_date;


-- 15. TOP 10 CUSTOMERS BY SALES
-- Groups orders by customer and calculates each customer's
-- total purchase value.
-- TOP 10 displays the ten customers with the highest sales.

SELECT TOP 10
    customer_name,
    SUM(total_price) AS Total_Sales
FROM Sales
GROUP BY customer_name
ORDER BY Total_Sales DESC;


-- 16. CLASSIFY ORDERS USING CASE
-- Classifies orders into High, Medium, and Low Value
-- based on their total price.
-- CASE applies conditions and returns a category label.

SELECT
    order_id,
    customer_name,
    total_price,
    CASE
        WHEN total_price >= 30000 THEN 'High Value'
        WHEN total_price >= 10000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS Order_Category
FROM Sales
ORDER BY total_price DESC;


-- 17. SUBQUERY
-- First calculates the average order value.
-- The outer query displays orders whose total price
-- is greater than that average.
-- The inner query is called a subquery.

SELECT
    order_id,
    customer_name,
    total_price
FROM Sales
WHERE total_price > (
    SELECT AVG(CAST(total_price AS DECIMAL(10,2)))
    FROM Sales
)
ORDER BY total_price DESC;


-- 18. WEEK 2 ASSIGNMENT: AVERAGE ORDER VALUE
-- Calculates the total number of orders, total sales,
-- and average order value.
-- CAST converts total_price into a decimal value
-- so the average retains decimal precision.

SELECT
    COUNT(*) AS Total_Orders,
    SUM(total_price) AS Total_Sales,
    AVG(CAST(total_price AS DECIMAL(10,2))) AS Average_Order_Value
FROM Sales;

