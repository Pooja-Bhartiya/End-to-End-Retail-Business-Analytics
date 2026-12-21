
-- PROJECT 3: ONLINE RETAIL DATA ANALYSIS
-- QUERY 2: CHECK IMPORTED TABLE NAME

-- Select our project database
USE RetailAnalyticsDB;
GO

-- Display the names of tables in this database
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';




-- QUERY 3: COUNT TOTAL RETAIL RECORDS

-- Count the total number of rows in our raw table
SELECT COUNT(*) AS Total_Rows
FROM dbo.Retail_Raw;



-- PROJECT 3: CHECK CURRENT DATABASE

-- Display the database currently selected
SELECT DB_NAME() AS Current_Database;



-- PROJECT 3: SELECT THE PROJECT DATABASE
USE RetailAnalyticsDB;
GO

-- Check the tables available in the project database
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';



-- PROJECT 3: FIND THE SCHEMA OF THE RAW TABLE
USE RetailAnalyticsDB;
GO

SELECT TABLE_SCHEMA, TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_NAME = 'Retail_Raw';


-- PROJECT 3: COUNT RAW RETAIL RECORDS
SELECT COUNT(*) AS Total_Rows
FROM dbo.Retail_Raw;



-- PROJECT 3: COUNT RAW RETAIL RECORDS
-- Use the full database, schema and table name
SELECT COUNT(*) AS Total_Rows
FROM [RetailAnalyticsDB].[dbo].[Retail_Raw];



-- PROJECT 3: INSPECT RAW RETAIL DATA
-- Display the first 10 records
SELECT TOP 10 *
FROM [RetailAnalyticsDB].[dbo].[Retail_Raw];



-- PROJECT 3: CHECK RAW DATA COLUMNS
-- Display column names and their data types
SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM [RetailAnalyticsDB].INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Retail_Raw'
ORDER BY ORDINAL_POSITION;



-- PROJECT 3: CHECK QUANTITY DATA
-- Display values that cannot be converted to numbers

SELECT TOP 20 Quantity
FROM [RetailAnalyticsDB].[dbo].[Retail_Raw]
WHERE TRY_CONVERT(INT, Quantity) IS NULL;




-- PROJECT 3: CHECK UNIT PRICE DATA
-- Find values that cannot be converted into decimal numbers

SELECT TOP 20 UnitPrice
FROM [RetailAnalyticsDB].[dbo].[Retail_Raw]
WHERE TRY_CONVERT(DECIMAL(18,4), UnitPrice) IS NULL;




-- PROJECT 3: CHECK MISSING CUSTOMER IDs
-- Count records where CustomerID is missing

SELECT COUNT(*) AS Missing_Customer_IDs
FROM [RetailAnalyticsDB].[dbo].[Retail_Raw]
WHERE CustomerID IS NULL;




-- PROJECT 3: CHECK EXACT DUPLICATE ROWS
-- Group records by all 8 columns.
-- Groups appearing more than once are duplicates.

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
FROM [RetailAnalyticsDB].[dbo].[Retail_Raw]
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




-- PROJECT 3: COUNT EXTRA DUPLICATE RECORDS
-- Each duplicate group keeps one original record.
-- Count only the additional copies.

SELECT
    SUM(Duplicate_Count - 1) AS Extra_Duplicate_Records
FROM
(
    SELECT COUNT(*) AS Duplicate_Count
    FROM [RetailAnalyticsDB].[dbo].[Retail_Raw]
    GROUP BY
        InvoiceNo,
        StockCode,
        Description,
        Quantity,
        InvoiceDate,
        UnitPrice,
        CustomerID,
        Country
    HAVING COUNT(*) > 1
) AS DuplicateGroups;




-- PROJECT 3: CHECK CANCELLED INVOICES
-- Count invoice records beginning with C

SELECT COUNT(*) AS Cancellation_Records
FROM [RetailAnalyticsDB].[dbo].[Retail_Raw]
WHERE InvoiceNo LIKE 'C%';



-- PROJECT 3: CHECK NEGATIVE QUANTITIES
-- Identify records with negative quantities

SELECT COUNT(*) AS Negative_Quantity_Records
FROM [RetailAnalyticsDB].[dbo].[Retail_Raw]
WHERE TRY_CONVERT(INT, Quantity) < 0;



-- PROJECT 3: CHECK NEGATIVE UNIT PRICES
-- Identify records with prices below zero

SELECT COUNT(*) AS Negative_UnitPrice_Records
FROM [RetailAnalyticsDB].[dbo].[Retail_Raw]
WHERE UnitPrice < 0;



-- PROJECT 3: CHECK ZERO UNIT PRICES
-- Count records where UnitPrice is zero

SELECT COUNT(*) AS Zero_UnitPrice_Records
FROM [RetailAnalyticsDB].[dbo].[Retail_Raw]
WHERE UnitPrice = 0;




-- PROJECT 3: INSPECT CANCELLATION RECORDS
-- Display 10 examples of invoices beginning with C

SELECT TOP 10 *
FROM [RetailAnalyticsDB].[dbo].[Retail_Raw]
WHERE InvoiceNo LIKE 'C%';



-- PROJECT 3: INSPECT NEGATIVE UNIT PRICES
-- Display both records with negative prices

SELECT *
FROM [RetailAnalyticsDB].[dbo].[Retail_Raw]
WHERE UnitPrice < 0;




-- PROJECT 3: INSPECT ZERO UNIT PRICE RECORDS
-- Display 10 examples for investigation

SELECT TOP 10 *
FROM [RetailAnalyticsDB].[dbo].[Retail_Raw]
WHERE UnitPrice = 0;


-- PROJECT 3: CHECK MISSING DESCRIPTIONS
-- Count records with missing product descriptions

SELECT COUNT(*) AS Missing_Descriptions
FROM [RetailAnalyticsDB].[dbo].[Retail_Raw]
WHERE Description IS NULL;



-- PROJECT 3: CHECK MISSING STOCK CODES
-- Count records without a product stock code

SELECT COUNT(*) AS Missing_StockCodes
FROM [RetailAnalyticsDB].[dbo].[Retail_Raw]
WHERE StockCode IS NULL;



-- PROJECT 3: CHECK MISSING INVOICE DATES
-- Count records without an invoice date

SELECT COUNT(*) AS Missing_Invoice_Dates
FROM [RetailAnalyticsDB].[dbo].[Retail_Raw]
WHERE InvoiceDate IS NULL;


-- PROJECT 3: CHECK MISSING INVOICE NUMBERS

SELECT COUNT(*) AS Missing_Invoice_Numbers
FROM [RetailAnalyticsDB].[dbo].[Retail_Raw]
WHERE InvoiceNo IS NULL;


-- PROJECT 3: CHECK MISSING COUNTRIES

SELECT COUNT(*) AS Missing_Countries
FROM [RetailAnalyticsDB].[dbo].[Retail_Raw]
WHERE Country IS NULL;