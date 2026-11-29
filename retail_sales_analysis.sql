
-- =====================================================
-- PROJECT: RETAIL SALES ANALYSIS
-- ORGANIZATION: SCHOLARLY WORKS LTD
-- TOOL: SQLite
-- DATASET: Retail Sales Dataset (1,000 records)
-- =====================================================


-- 1. TOTAL REVENUE
SELECT
    SUM(CAST("Total Amount" AS REAL)) AS total_revenue
FROM retail_sales;


-- 2. REVENUE BY PRODUCT CATEGORY
SELECT
    "Product Category",
    SUM(CAST("Total Amount" AS REAL)) AS total_revenue
FROM retail_sales
GROUP BY "Product Category"
ORDER BY total_revenue DESC;


-- 3. MONTHLY REVENUE
SELECT
    strftime('%m',
        substr(Date, 7, 4) || '-' ||
        substr(Date, 4, 2) || '-' ||
        substr(Date, 1, 2)
    ) AS sales_month,
    SUM(CAST("Total Amount" AS REAL)) AS monthly_revenue
FROM retail_sales
GROUP BY sales_month
ORDER BY monthly_revenue DESC;


-- 4. CUSTOMER SPENDING BY GENDER
SELECT
    Gender,
    SUM(CAST("Total Amount" AS REAL)) AS total_spending,
    COUNT(*) AS transactions,
    ROUND(AVG(CAST("Total Amount" AS REAL)), 2) AS average_spending
FROM retail_sales
GROUP BY Gender
ORDER BY total_spending DESC;


-- 5. TOP 10 CUSTOMERS BY SPENDING
SELECT
    "Customer ID",
    COUNT(*) AS total_transactions,
    SUM(CAST("Total Amount" AS REAL)) AS total_spending
FROM retail_sales
GROUP BY "Customer ID"
ORDER BY total_spending DESC
LIMIT 10;


-- 6. AVERAGE TRANSACTION VALUE
SELECT
    ROUND(AVG(CAST("Total Amount" AS REAL)), 2)
        AS average_transaction_value
FROM retail_sales;


-- 7. QUANTITY SOLD BY CATEGORY
SELECT
    "Product Category",
    SUM(CAST(Quantity AS INTEGER)) AS total_quantity_sold
FROM retail_sales
GROUP BY "Product Category"
ORDER BY total_quantity_sold DESC;


-- 8. AVERAGE CUSTOMER AGE
SELECT
    ROUND(AVG(CAST(Age AS INTEGER)), 1) AS average_customer_age
FROM retail_sales;


-- 9. REVENUE BY CUSTOMER AGE GROUP
SELECT
    CASE
        WHEN CAST(Age AS INTEGER) BETWEEN 18 AND 25 THEN '18-25'
        WHEN CAST(Age AS INTEGER) BETWEEN 26 AND 35 THEN '26-35'
        WHEN CAST(Age AS INTEGER) BETWEEN 36 AND 45 THEN '36-45'
        WHEN CAST(Age AS INTEGER) BETWEEN 46 AND 55 THEN '46-55'
        ELSE '56+'
    END AS age_group,
    SUM(CAST("Total Amount" AS REAL)) AS total_revenue
FROM retail_sales
GROUP BY age_group
ORDER BY total_revenue DESC;


-- 10. AVERAGE TRANSACTION AMOUNT BY CATEGORY
SELECT
    "Product Category",
    ROUND(AVG(CAST("Total Amount" AS REAL)), 2)
        AS average_transaction_amount
FROM retail_sales
GROUP BY "Product Category"
ORDER BY average_transaction_amount DESC;


-- 11. REVENUE BY DAY OF THE WEEK
SELECT
    CASE CAST(strftime('%w',
        substr(Date, 7, 4) || '-' ||
        substr(Date, 4, 2) || '-' ||
        substr(Date, 1, 2)
    ) AS INTEGER)
        WHEN 0 THEN 'Sunday'
        WHEN 1 THEN 'Monday'
        WHEN 2 THEN 'Tuesday'
        WHEN 3 THEN 'Wednesday'
        WHEN 4 THEN 'Thursday'
        WHEN 5 THEN 'Friday'
        WHEN 6 THEN 'Saturday'
    END AS day_of_week,
    SUM(CAST("Total Amount" AS REAL)) AS total_revenue
FROM retail_sales
GROUP BY day_of_week
ORDER BY total_revenue DESC;


-- 12. QUANTITY AND REVENUE BY CATEGORY
SELECT
    "Product Category",
    SUM(CAST(Quantity AS INTEGER)) AS units_sold,
    SUM(CAST("Total Amount" AS REAL)) AS total_revenue,
    ROUND(
        SUM(CAST("Total Amount" AS REAL)) /
        SUM(CAST(Quantity AS REAL)), 2
    ) AS revenue_per_unit
FROM retail_sales
GROUP BY "Product Category"
ORDER BY total_revenue DESC;
