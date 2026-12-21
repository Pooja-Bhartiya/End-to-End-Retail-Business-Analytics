-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 4: BUSINESS ANALYSIS
-- STEP 1: SELECT THE PROJECT DATABASE

USE RetailAnalyticsDB;
GO



-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 4: BUSINESS ANALYSIS
-- STEP 2: VERIFY THE CLEANED TABLE

SELECT COUNT(*) AS Total_Cleaned_Records
FROM [dbo].[Retail_Cleaned];




-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 4: BUSINESS ANALYSIS
-- STEP 3: CALCULATE OVERALL SALES REVENUE

SELECT
    SUM(Quantity * UnitPrice) AS Total_Revenue
FROM [dbo].[Retail_Cleaned];




-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 4: BUSINESS ANALYSIS
-- STEP 4: CALCULATE TOTAL QUANTITY SOLD

SELECT
    SUM(Quantity) AS Total_Quantity_Sold
FROM [dbo].[Retail_Cleaned];




-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 4: BUSINESS ANALYSIS
-- STEP 5: CALCULATE AVERAGE ORDER VALUE

SELECT
    SUM(Quantity * UnitPrice) /
    COUNT(DISTINCT InvoiceNo) AS Average_Order_Value
FROM [dbo].[Retail_Cleaned];




-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 4: BUSINESS ANALYSIS
-- STEP 6: CALCULATE AVERAGE SELLING PRICE PER UNIT

SELECT
    SUM(Quantity * UnitPrice) /
    SUM(Quantity) AS Average_Selling_Price
FROM [dbo].[Retail_Cleaned];




-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 4: BUSINESS ANALYSIS
-- STEP 7: COUNT UNIQUE CUSTOMERS

SELECT
    COUNT(DISTINCT CustomerID) AS Total_Unique_Customers
FROM [dbo].[Retail_Cleaned];



-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 4: BUSINESS ANALYSIS
-- STEP 8: CALCULATE REVENUE BY COUNTRY

SELECT
    Country,
    SUM(Quantity * UnitPrice) AS Total_Revenue
FROM [dbo].[Retail_Cleaned]
GROUP BY Country
ORDER BY Total_Revenue DESC;





-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 4: BUSINESS ANALYSIS
-- STEP 9: CALCULATE MONTHLY REVENUE

SELECT
    YEAR(InvoiceDate) AS Sales_Year,
    MONTH(InvoiceDate) AS Sales_Month,
    SUM(Quantity * UnitPrice) AS Monthly_Revenue
FROM [dbo].[Retail_Cleaned]
GROUP BY
    YEAR(InvoiceDate),
    MONTH(InvoiceDate)
ORDER BY
    Sales_Year,
    Sales_Month;




	-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 4: BUSINESS ANALYSIS
-- STEP 10: FIND TOP 10 PRODUCTS BY REVENUE

SELECT TOP 10
    StockCode,
    Description,
    SUM(Quantity) AS Total_Quantity_Sold,
    SUM(Quantity * UnitPrice) AS Total_Revenue
FROM [dbo].[Retail_Cleaned]
GROUP BY
    StockCode,
    Description
ORDER BY
    Total_Revenue DESC;





	-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 4: BUSINESS ANALYSIS
-- STEP 11: FIND TOP 10 CUSTOMERS BY REVENUE

SELECT TOP 10
    CustomerID,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity,
    SUM(Quantity * UnitPrice) AS Total_Revenue
FROM [dbo].[Retail_Cleaned]
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
ORDER BY Total_Revenue DESC;




-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 4: BUSINESS ANALYSIS
-- STEP 12: FIND TOP 10 PRODUCTS BY QUANTITY SOLD

SELECT TOP 10
    StockCode,
    Description,
    SUM(Quantity) AS Total_Quantity_Sold
FROM [dbo].[Retail_Cleaned]
GROUP BY
    StockCode,
    Description
ORDER BY
    Total_Quantity_Sold DESC;





	-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 4: BUSINESS ANALYSIS
-- STEP 13: CALCULATE AVERAGE INVOICE VALUE BY COUNTRY

SELECT
    Country,
    COUNT(DISTINCT InvoiceNo) AS Total_Invoices,
    SUM(Quantity * UnitPrice) AS Total_Revenue,
    SUM(Quantity * UnitPrice) /
    COUNT(DISTINCT InvoiceNo) AS Average_Invoice_Value
FROM [dbo].[Retail_Cleaned]
GROUP BY Country
ORDER BY Average_Invoice_Value DESC;





-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 4: BUSINESS ANALYSIS
-- STEP 14: ANALYZE CUSTOMER ORDER FREQUENCY

SELECT
    CustomerID,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders
FROM [dbo].[Retail_Cleaned]
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
ORDER BY Total_Orders DESC;




-- STEP 15: CALCULATE MONTHLY ORDER COUNTS

SELECT
    YEAR(InvoiceDate) AS Sales_Year,
    MONTH(InvoiceDate) AS Sales_Month,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders
FROM [dbo].[Retail_Cleaned]
GROUP BY
    YEAR(InvoiceDate),
    MONTH(InvoiceDate)
ORDER BY
    Sales_Year,
    Sales_Month;




	-- STEP 16: CALCULATE MONTHLY AVERAGE ORDER VALUE

SELECT
    YEAR(InvoiceDate) AS Sales_Year,
    MONTH(InvoiceDate) AS Sales_Month,
    SUM(Quantity * UnitPrice) AS Monthly_Revenue,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders,
    SUM(Quantity * UnitPrice) /
        COUNT(DISTINCT InvoiceNo) AS Average_Order_Value
FROM [dbo].[Retail_Cleaned]
GROUP BY
    YEAR(InvoiceDate),
    MONTH(InvoiceDate)
ORDER BY
    Sales_Year,
    Sales_Month;




	-- STEP 17: ANALYZE REVENUE BY DAY OF THE WEEK

SELECT
    DATENAME(WEEKDAY, InvoiceDate) AS Day_Name,
    DATEPART(WEEKDAY, InvoiceDate) AS Day_Number,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders,
    SUM(Quantity * UnitPrice) AS Total_Revenue
FROM [dbo].[Retail_Cleaned]
GROUP BY
    DATENAME(WEEKDAY, InvoiceDate),
    DATEPART(WEEKDAY, InvoiceDate)
ORDER BY
    Day_Number;




	-- STEP 18: VERIFY SATURDAY TRANSACTIONS

SELECT
    COUNT(*) AS Saturday_Records,
    COUNT(DISTINCT InvoiceNo) AS Saturday_Orders,
    SUM(Quantity * UnitPrice) AS Saturday_Revenue
FROM [dbo].[Retail_Cleaned]
WHERE DATENAME(WEEKDAY, InvoiceDate) = 'Saturday';




-- STEP 19: CALCULATE WEEKDAY REVENUE CONTRIBUTION

SELECT
    DATENAME(WEEKDAY, InvoiceDate) AS Day_Name,
    SUM(Quantity * UnitPrice) AS Total_Revenue,
    SUM(Quantity * UnitPrice) * 100.0 /
        (SELECT SUM(Quantity * UnitPrice)
         FROM [dbo].[Retail_Cleaned]) AS Revenue_Percentage
FROM [dbo].[Retail_Cleaned]
GROUP BY
    DATENAME(WEEKDAY, InvoiceDate)
ORDER BY
    Revenue_Percentage DESC;