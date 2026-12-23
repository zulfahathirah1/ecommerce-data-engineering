
-- Count the total imported records
SELECT COUNT(*) AS total_rows
FROM stg_online_retail;

-- Preview the first 10 imported records
SELECT *
FROM stg_online_retail
ORDER BY row_id
LIMIT 10;


-- Check whether Revenue matches Quantity multiplied by UnitPrice
SELECT COUNT(*) AS revenue_errors
FROM stg_online_retail
WHERE "Revenue" <> ("Quantity" * "UnitPrice");


-- Validate row_id uniqueness and missing values
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT row_id) AS unique_row_ids,
    COUNT(*) - COUNT(row_id) AS null_row_ids
FROM stg_online_retail;

-- Compare total records and records with CustomerID
SELECT
    COUNT(*) AS total_records,
    COUNT("CustomerID") AS records_with_customer_id,
    COUNT(*) - COUNT("CustomerID") AS missing_customer_id
FROM stg_online_retail;

-- Select specific columns
SELECT
    "InvoiceNo",
    "StockCode",
    "Quantity",
    "Revenue"
FROM stg_online_retail
LIMIT 10;

-- Find transactions from the United Kingdom
SELECT
    "InvoiceNo",
    "Country",
    "Revenue"
FROM stg_online_retail
WHERE "Country" = 'United Kingdom'
LIMIT 10;

-- Show the 10 highest revenue transactions
SELECT
    "InvoiceNo",
    "Country",
    "Revenue"
FROM stg_online_retail
ORDER BY "Revenue" DESC
LIMIT 10;

-- Show the 10 transactions with the lowest quantity
SELECT
    "InvoiceNo",
    "Quantity",
    "Revenue"
FROM stg_online_retail
ORDER BY "Quantity" ASC
LIMIT 10;

-- Show unique countries
SELECT DISTINCT
    "Country"
FROM stg_online_retail
ORDER BY "Country" ASC;

-- Calculate total revenue for each country
SELECT
    "Country",
    SUM("Revenue") AS total_revenue
FROM stg_online_retail
GROUP BY "Country"
ORDER BY total_revenue DESC;

-- Count all transactions
SELECT COUNT(*) AS total_transactions
FROM stg_online_retail;

-- Count unique products for each invoice
SELECT
    "InvoiceNo",
    COUNT(DISTINCT "StockCode") AS unique_products
FROM stg_online_retail
GROUP BY "InvoiceNo"
ORDER BY unique_products DESC;

-- Find the top 5 countries by unique customer count
SELECT
    "Country",
    COUNT(DISTINCT "CustomerID") AS total_customer
FROM stg_online_retail
GROUP BY "Country"
ORDER BY total_customer DESC
LIMIT 5;

-- Find countries with more than 100 unique customers
SELECT
    "Country",
    COUNT(DISTINCT "CustomerID") AS total_customer
FROM stg_online_retail
GROUP BY "Country"
HAVING COUNT(DISTINCT "CustomerID") > 100
ORDER BY total_customer DESC;

-- Find countries with total revenue of at least 10,000
SELECT
    "Country",
    SUM("Revenue") AS total_revenue
FROM stg_online_retail
GROUP BY "Country"
HAVING total_revenue >= 10000
ORDER BY total_revenue DESC;

-- Find the top 10 countries by positive revenue
SELECT
    "Country",
    SUM("Revenue") AS total_revenue
FROM stg_online_retail
WHERE "Revenue" > 0
GROUP BY "Country"
HAVING SUM("Revenue") > 50000
ORDER BY total_revenue DESC
LIMIT 10;

-- Find records with missing CustomerID
SELECT *
FROM stg_online_retail
WHERE "CustomerID" IS NULL;

-- Replace missing CustomerID with 'Unknown'
SELECT
    "InvoiceNo",
    COALESCE("CustomerID", 'Unknown') AS customer_id
FROM stg_online_retail
LIMIT 10;

-- Convert empty strings into NULL
SELECT
    NULLIF("Description", '') AS "Description"
FROM stg_online_retail;

-- Convert empty strings and NULL values into a default description
SELECT
    COALESCE(
        NULLIF("Description", ''),
        'No Description'
    ) AS "Description"
FROM stg_online_retail;

-- Remove leading and trailing spaces
SELECT TRIM('   Hello World   ');

-- Count all missing or blank descriptions
SELECT
    COUNT(*) AS missing_descriptions
FROM stg_online_retail
WHERE NULLIF(TRIM("Description"), '') IS NULL;
