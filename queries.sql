-- ============================================================
-- Online Retail Sales & Customer Overview (Dec 2010 – Dec 2011)
-- Table: online_retail_cleaned
-- ============================================================

-- 1. Global KPI Summary
-- (Excludes guest/unidentified transactions where Customer ID = 0)
SELECT
    ROUND(SUM(Revenue), 2) AS total_revenue,
    COUNT(DISTINCT InvoiceNo) AS total_orders,
    COUNT(DISTINCT CASE WHEN CustomerID <> 0 THEN CustomerID END) AS known_customers
FROM online_retail_cleaned;


-- 2. Monthly Revenue Trend (2010-12 to 2011-12)
SELECT
    YearMonth,
    ROUND(SUM(Revenue), 2) AS monthly_revenue,
    COUNT(DISTINCT InvoiceNo) AS monthly_orders
FROM online_retail_cleaned
GROUP BY YearMonth
ORDER BY YearMonth ASC;


-- 3. Top 10 Countries by Revenue
SELECT
    Country,
    ROUND(SUM(Revenue), 2) AS total_revenue,
    COUNT(DISTINCT InvoiceNo) AS total_orders,
    COUNT(DISTINCT CASE WHEN CustomerID <> 0 THEN CustomerID END) AS known_customers
FROM online_retail_cleaned
GROUP BY Country
ORDER BY total_revenue DESC
LIMIT 10;


-- 4. Top 10 Physical Products by Revenue
-- (Excludes non-product fee/adjustment codes: POST, M, DOT)
SELECT
    StockCode,
    Description,
    ROUND(SUM(Revenue), 2) AS total_revenue
FROM online_retail_cleaned
WHERE StockCode NOT IN ('POST', 'M', 'DOT')
GROUP BY StockCode, Description
ORDER BY total_revenue DESC
LIMIT 10;


-- 5. Top Market Deep Dive: United Kingdom
SELECT
    ROUND(SUM(Revenue), 2) AS uk_revenue,
    COUNT(DISTINCT InvoiceNo) AS uk_orders,
    COUNT(DISTINCT CASE WHEN CustomerID <> 0 THEN CustomerID END) AS uk_known_customers
FROM online_retail_cleaned
WHERE Country = 'United Kingdom';