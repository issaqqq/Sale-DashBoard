CREATE DATABASE sales_dashboard;
USE sales_dashboard;

CREATE TABLE sales_data (
    Sale_Month VARCHAR(20),
    Sale_Year INT,
    Product_Type VARCHAR(50),
    Product_ID VARCHAR(20),
    Salesperson VARCHAR(50),
    Region VARCHAR(50),
    Sales DECIMAL(10, 2),
    Units INT
);

-- yaha se baki hai

-- calc core KPIs
SELECT 
    SUM(Sales) AS Total_Sales,
    SUM(Units) AS Total_Quantity_Sold,
    AVG(Sales) AS Average_Transaction_Value
FROM sales_data;

-- find top performing products
SELECT 
    Product_Type, 
    SUM(Sales) AS Total_Sales,
    SUM(Units) AS Total_Units_Sold
FROM sales_data
GROUP BY Product_Type
ORDER BY Total_Sales DESC;

-- best performing region
SELECT 
    Region, 
    SUM(Sales) AS Total_Sales
FROM sales_data
GROUP BY Region
ORDER BY Total_Sales DESC;

-- monthly sales trend
SELECT 
    Sale_Month, 
    SUM(Sales) AS Monthly_Sales
FROM sales_data
GROUP BY Sale_Month
ORDER BY 
    CASE Sale_Month
        WHEN 'January' THEN 1
        WHEN 'February' THEN 2
        WHEN 'March' THEN 3
        WHEN 'April' THEN 4
        WHEN 'May' THEN 5
        WHEN 'June' THEN 6
        WHEN 'July' THEN 7
        WHEN 'August' THEN 8
        WHEN 'September' THEN 9
        WHEN 'October' THEN 10
        WHEN 'November' THEN 11
        WHEN 'December' THEN 12
    END;