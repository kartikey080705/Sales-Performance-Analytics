USE sales_analytics;
-- Overall Business Performance
SELECT
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    COUNT(DISTINCT `Order ID`) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity_Sold,
    ROUND(
        (SUM(Profit) / SUM(Sales)) * 100, 2
    ) AS Profit_Margin_Percentage
FROM orders;

-- Regional Sales and Profit Analysis

SELECT
    Region,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    COUNT(DISTINCT `Order ID`) AS Total_Orders

FROM orders

GROUP BY Region

ORDER BY Total_Sales DESC;

USE sales_analytics;

-- 1. Overall Business Performance

SELECT
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    COUNT(DISTINCT `Order ID`) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity,
    ROUND(SUM(Profit)/SUM(Sales)*100, 2) AS Profit_Margin
FROM orders;


-- 2. Regional Sales Performance

SELECT
    Region,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM orders
GROUP BY Region
ORDER BY Total_Sales DESC;


-- 3. Category Performance

SELECT
    Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM orders
GROUP BY Category
ORDER BY Total_Sales DESC;


-- 4. Sub-Category Performance

SELECT
    `Sub-Category`,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM orders
GROUP BY `Sub-Category`
ORDER BY Total_Profit DESC;


-- 5. Monthly Sales Trend

SELECT
    DATE_FORMAT(
        STR_TO_DATE(`Order Date`, '%m/%d/%Y'),
        '%Y-%m'
    ) AS Sales_Month,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM orders
GROUP BY Sales_Month
ORDER BY Sales_Month;


-- 6. Yearly Sales Performance

SELECT
    YEAR(STR_TO_DATE(`Order Date`, '%m/%d/%Y')) AS Sales_Year,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM orders
GROUP BY Sales_Year
ORDER BY Sales_Year;


-- 7. Top 10 Products

SELECT
    `Product Name`,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM orders
GROUP BY `Product Name`
ORDER BY Total_Sales DESC
LIMIT 10;


-- 8. Customer Segment Analysis

SELECT
    Segment,
    COUNT(DISTINCT `Customer ID`) AS Total_Customers,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM orders
GROUP BY Segment
ORDER BY Total_Sales DESC;


-- 9. Discount Impact Analysis

SELECT
    Discount,
    COUNT(*) AS Total_Records,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM orders
GROUP BY Discount
ORDER BY Discount;


-- 10. Loss-Making Products

SELECT
    `Product Name`,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM orders
GROUP BY `Product Name`
HAVING SUM(Profit) < 0
ORDER BY Total_Profit ASC;