-- 3. DATA OVERVIEW
-- =========================================

SELECT COUNT(*) AS Total_Rows FROM bmw_sales;

SELECT DISTINCT Model FROM bmw_sales;

SELECT 
    MIN(Year) AS Start_Year,
    MAX(Year) AS End_Year
FROM bmw_sales;

-- =========================================
-- 4. TOTAL REVENUE
-- =========================================

SELECT 
    SUM(Price_USD * Sales_Volume) AS Total_Revenue
FROM bmw_sales;

-- =========================================
-- 5. SALES TREND BY YEAR
-- =========================================

SELECT 
    Year,
    SUM(Sales_Volume) AS Total_Sales
FROM bmw_sales
GROUP BY Year
ORDER BY Year;

-- =========================================
-- 6. SALES BY REGION
-- =========================================

SELECT 
    Region,
    SUM(Sales_Volume) AS Total_Sales
FROM bmw_sales
GROUP BY Region
ORDER BY Total_Sales DESC;

-- =========================================
-- 7. TOP 10 MODELS
-- =========================================

SELECT TOP 10
    Model,
    SUM(Sales_Volume) AS Total_Sales
FROM bmw_sales
GROUP BY Model
ORDER BY Total_Sales DESC;

-- =========================================
-- 8. AVG PRICE PER MODEL
-- =========================================

SELECT 
    Model,
    AVG(Price_USD) AS Avg_Price
FROM bmw_sales
GROUP BY Model
ORDER BY Avg_Price DESC;

-- =========================================
-- 9. FUEL TYPE ANALYSIS
-- =========================================

SELECT 
    Fuel_Type,
    SUM(Sales_Volume) AS Total_Sales
FROM bmw_sales
GROUP BY Fuel_Type
ORDER BY Total_Sales DESC;

-- =========================================
-- 10. TRANSMISSION ANALYSIS
-- =========================================

SELECT 
    Transmission,
    SUM(Sales_Volume) AS Total_Sales
FROM bmw_sales
GROUP BY Transmission;

-- =========================================
-- 11. PRICE VS MILEAGE
-- =========================================

SELECT 
    Mileage_KM,
    AVG(Price_USD) AS Avg_Price
FROM bmw_sales
GROUP BY Mileage_KM
ORDER BY Mileage_KM;

-- =========================================
-- 12. SALES CLASSIFICATION
-- =========================================

SELECT 
    Sales_Classification,
    COUNT(*) AS Count_Records
FROM bmw_sales
GROUP BY Sales_Classification;

-- =========================================
-- 13. BEST YEAR BY REVENUE
-- =========================================

SELECT TOP 1
    Year,
    SUM(Price_USD * Sales_Volume) AS Revenue
FROM bmw_sales
GROUP BY Year
ORDER BY Revenue DESC;

-- =========================================
-- 14. ELECTRIC VS PETROL
-- =========================================

SELECT 
    Fuel_Type,
    SUM(Sales_Volume) AS Total_Sales,
    AVG(Price_USD) AS Avg_Price
FROM bmw_sales
WHERE Fuel_Type IN ('Electric', 'Petrol')
GROUP BY Fuel_Type;

-- =========================================
-- 15. KPI SUMMARY (DASHBOARD READY)
-- =========================================

SELECT 
    COUNT(*) AS Total_Transactions,
    SUM(Sales_Volume) AS Total_Units_Sold,
    SUM(Price_USD * Sales_Volume) AS Total_Revenue,
    AVG(Price_USD) AS Avg_Price
FROM bmw_sales;