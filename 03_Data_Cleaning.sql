-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 3: DATA CLEANING
-- STEP 1: SELECT THE PROJECT DATABASE

USE RetailAnalyticsDB;
GO



-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 3: DATA CLEANING
-- STEP 2: VERIFY THE RAW TABLE

-- Count all records in the original raw table
SELECT COUNT(*) AS Raw_Total_Records
FROM [dbo].[Retail_Raw];



-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 3: DATA CLEANING
-- STEP 3: VERIFY BAD DEBT ADJUSTMENTS

SELECT COUNT(*) AS Bad_Debt_Adjustment_Records
FROM [dbo].[Retail_Raw]
WHERE Description = 'Adjust bad debt';




-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 3: DATA CLEANING
-- STEP 4: INSPECT ALL BAD DEBT ADJUSTMENTS

SELECT *
FROM [dbo].[Retail_Raw]
WHERE Description = 'Adjust bad debt';




-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 3: DATA CLEANING
-- STEP 5: COUNT BAD DEBT ADJUSTMENT RECORDS

SELECT
    COUNT(*) AS Bad_Debt_Adjustment_Records,
    SUM(UnitPrice) AS Net_Adjustment_Amount
FROM [dbo].[Retail_Raw]
WHERE Description = 'Adjust bad debt';




-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 3: DATA CLEANING
-- STEP 6: CHECK WHETHER THE CLEANED TABLE ALREADY EXISTS

SELECT OBJECT_ID('dbo.Retail_Cleaned', 'U') AS Cleaned_Table_ID;





-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 3: DATA CLEANING
-- STEP 7: CREATE THE CLEANED RETAIL TABLE

WITH RankedRecords AS
(
    SELECT
        InvoiceNo,
        StockCode,
        Description,
        Quantity,
        InvoiceDate,
        UnitPrice,
        CustomerID,
        Country,
        ROW_NUMBER() OVER
        (
            PARTITION BY
                InvoiceNo,
                StockCode,
                Description,
                Quantity,
                InvoiceDate,
                UnitPrice,
                CustomerID,
                Country
            ORDER BY InvoiceNo
        ) AS RowNumber
    FROM [dbo].[Retail_Raw]
)
SELECT
    InvoiceNo,
    StockCode,
    Description,
    TRY_CONVERT(INT, Quantity) AS Quantity,
    InvoiceDate,
    TRY_CONVERT(DECIMAL(18,4), UnitPrice) AS UnitPrice,
    CustomerID,
    Country
INTO [dbo].[Retail_Cleaned]
FROM RankedRecords
WHERE
    RowNumber = 1
    AND InvoiceNo NOT LIKE 'C%'
    AND TRY_CONVERT(INT, Quantity) > 0
    AND TRY_CONVERT(DECIMAL(18,4), UnitPrice) > 0
    AND Description <> 'Adjust bad debt';



	-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 3: DATA CLEANING
-- STEP 8: VERIFY THE CLEANED TABLE RECORD COUNT

SELECT COUNT(*) AS Cleaned_Total_Records
FROM [dbo].[Retail_Cleaned];




-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 3: DATA CLEANING
-- STEP 9: COMPARE RAW AND CLEANED RECORD COUNTS

SELECT
    (SELECT COUNT(*) FROM [dbo].[Retail_Raw]) AS Raw_Records,
    (SELECT COUNT(*) FROM [dbo].[Retail_Cleaned]) AS Cleaned_Records,
    (SELECT COUNT(*) FROM [dbo].[Retail_Raw])
    -
    (SELECT COUNT(*) FROM [dbo].[Retail_Cleaned]) AS Records_Excluded;




	-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 3: DATA CLEANING
-- STEP 10: CHECK CANCELLATION-RELATED INVOICES

SELECT COUNT(*) AS Cancellation_Records_Remaining
FROM [dbo].[Retail_Cleaned]
WHERE InvoiceNo LIKE 'C%';



-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 3: DATA CLEANING
-- STEP 11: CHECK NEGATIVE QUANTITIES

SELECT COUNT(*) AS Negative_Quantity_Records_Remaining
FROM [dbo].[Retail_Cleaned]
WHERE Quantity < 0;




-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 3: DATA CLEANING
-- STEP 12: CHECK ZERO AND NEGATIVE UNIT PRICES

SELECT COUNT(*) AS Invalid_Price_Records_Remaining
FROM [dbo].[Retail_Cleaned]
WHERE UnitPrice <= 0;




-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 3: DATA CLEANING
-- STEP 13: CHECK BAD DEBT ADJUSTMENT RECORDS

SELECT COUNT(*) AS Bad_Debt_Records_Remaining
FROM [dbo].[Retail_Cleaned]
WHERE Description = 'Adjust bad debt';





-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 3: DATA CLEANING
-- STEP 14: CHECK EXACT DUPLICATE RECORDS

SELECT
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country,
    COUNT(*) AS Duplicate_Count
FROM [dbo].[Retail_Cleaned]
GROUP BY
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country
HAVING COUNT(*) > 1;





-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 3: DATA CLEANING
-- STEP 15: CHECK RETAINED MISSING VALUES

SELECT
    COUNT(*) AS Total_Cleaned_Records,
    SUM(CASE WHEN CustomerID IS NULL THEN 1 ELSE 0 END)
        AS Missing_CustomerID,
    SUM(CASE WHEN Description IS NULL THEN 1 ELSE 0 END)
        AS Missing_Description
FROM [dbo].[Retail_Cleaned];





-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 3: DATA CLEANING
-- STEP 16: CHECK ELIGIBLE RECORDS WITH MISSING DESCRIPTIONS

WITH RankedRecords AS
(
    SELECT
        InvoiceNo,
        StockCode,
        Description,
        Quantity,
        InvoiceDate,
        UnitPrice,
        CustomerID,
        Country,
        ROW_NUMBER() OVER
        (
            PARTITION BY
                InvoiceNo,
                StockCode,
                Description,
                Quantity,
                InvoiceDate,
                UnitPrice,
                CustomerID,
                Country
            ORDER BY InvoiceNo
        ) AS RowNumber
    FROM [dbo].[Retail_Raw]
)
SELECT COUNT(*) AS Eligible_Missing_Description_Records
FROM RankedRecords
WHERE
    RowNumber = 1
    AND Description IS NULL
    AND InvoiceNo NOT LIKE 'C%'
    AND TRY_CONVERT(INT, Quantity) > 0
    AND TRY_CONVERT(DECIMAL(18,4), UnitPrice) > 0;




	-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 3: DATA CLEANING
-- STEP 17: CHECK MISSING VALUES IN ESSENTIAL COLUMNS

SELECT
    SUM(CASE WHEN InvoiceNo IS NULL THEN 1 ELSE 0 END) AS Missing_InvoiceNo,
    SUM(CASE WHEN StockCode IS NULL THEN 1 ELSE 0 END) AS Missing_StockCode,
    SUM(CASE WHEN InvoiceDate IS NULL THEN 1 ELSE 0 END) AS Missing_InvoiceDate,
    SUM(CASE WHEN Country IS NULL THEN 1 ELSE 0 END) AS Missing_Country
FROM [dbo].[Retail_Cleaned];




-- PROJECT 3: RETAIL BUSINESS ANALYTICS
-- FILE 3: DATA CLEANING
-- STEP 18: FINAL DATA QUALITY SUMMARY

SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT InvoiceNo) AS Unique_Invoices,
    COUNT(DISTINCT StockCode) AS Unique_Products,
    COUNT(DISTINCT Country) AS Unique_Countries,
    MIN(InvoiceDate) AS First_Transaction_Date,
    MAX(InvoiceDate) AS Last_Transaction_Date
FROM [dbo].[Retail_Cleaned];