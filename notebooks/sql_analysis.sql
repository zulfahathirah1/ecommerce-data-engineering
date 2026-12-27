

-- Calculate positive, negative and net revenue
SELECT SUM("Revenue") as net_revenue, 
SUM(CASE WHEN "Revenue" >0 THEN "Revenue" ELSE 0 END) as positive_revenue, 
SUM (CASE WHEN "Revenue" <0 THEN "Revenue" ELSE 0 END) as negative_revenue 
FROM stg_online_retail;

-- Count positive and negative revenue records
SELECT
    COUNT(CASE WHEN "Revenue" > 0 THEN 1 END) AS positive_revenue_records,
    COUNT(CASE WHEN "Revenue" < 0 THEN 1 END) AS negative_revenue_records,
    COUNT(CASE WHEN "Revenue" = 0 THEN 1 END) AS zero_revenue_records
FROM stg_online_retail;

-- Calculate the percentage of negative revenue records
SELECT
    COUNT(CASE WHEN "Revenue" < 0 THEN 1 END) AS negative_revenue_records,
    COUNT(*) AS total_records,
    ROUND(
        COUNT(CASE WHEN "Revenue" < 0 THEN 1 END) * 100.0
        / NULLIF(COUNT(*), 0),
        2
    ) AS negative_revenue_percentage
FROM stg_online_retail;

-- Calculate the percentage of positive revenue records
SELECT
    COUNT(CASE WHEN "Revenue" > 0 THEN 1 END) AS positive_revenue_records,
    COUNT(*) AS total_records,
    ROUND(
        COUNT(CASE WHEN "Revenue" > 0 THEN 1 END) * 100.0
        / NULLIF(COUNT(*), 0),
        2
    ) AS positive_revenue_percentage
FROM stg_online_retail;

-- Count unique invoices by month
SELECT DATE_TRUNC('month', "InvoiceDate") AS month, COUNT(DISTINCT "InvoiceNo") AS invoice_count
FROM stg_online_retail
WHERE "InvoiceDate" >= '2011-11-01'
  AND "InvoiceDate" < '2012-01-01'
GROUP BY month
ORDER BY month ASC;

-- Calculate average net revenue per distinct invoice by month
SELECT
    DATE_TRUNC('month', "InvoiceDate") AS month,
    SUM("Revenue") / NULLIF(COUNT(DISTINCT "InvoiceNo"), 0)
        AS avg_net_revenue_per_invoice
FROM stg_online_retail
WHERE "InvoiceDate" >= '2011-11-01'
  AND "InvoiceDate" < '2012-01-01'
GROUP BY month
ORDER BY month ASC;

-- Compare positive, negative and net revenue by month
SELECT
    DATE_TRUNC('month', "InvoiceDate") AS month,
    SUM("Revenue") AS net_revenue,
    SUM(CASE WHEN "Revenue" > 0 THEN "Revenue" ELSE 0 END) AS positive_revenue,
    SUM(CASE WHEN "Revenue" < 0 THEN "Revenue" ELSE 0 END) AS negative_revenue
FROM stg_online_retail
WHERE "InvoiceDate" >= '2011-11-01'
  AND "InvoiceDate" < '2012-01-01'
GROUP BY month
ORDER BY month ASC;

-- Count negative revenue records by month
SELECT
    DATE_TRUNC('month', "InvoiceDate") AS month,
    COUNT(CASE WHEN "Revenue" < 0 THEN 1 END) AS negative_revenue_records
FROM stg_online_retail
WHERE "InvoiceDate" >= '2011-11-01'
  AND "InvoiceDate" < '2012-01-01'
GROUP BY month
ORDER BY month ASC;

-- Calculate average negative revenue per record by month
SELECT
    DATE_TRUNC('month', "InvoiceDate") AS month,
    SUM(CASE WHEN "Revenue" < 0 THEN "Revenue" ELSE 0 END)
        / NULLIF(COUNT(CASE WHEN "Revenue" < 0 THEN 1 END), 0)
        AS avg_negative_revenue_per_record
FROM stg_online_retail
WHERE "InvoiceDate" >= '2011-11-01'
  AND "InvoiceDate" < '2012-01-01'
GROUP BY month
ORDER BY month ASC;

-- Investigate negative revenue by product description
SELECT
    "Description",
    COUNT(*) AS negative_records,
    SUM("Revenue") AS total_negative_revenue
FROM stg_online_retail
WHERE "Revenue" < 0
GROUP BY "Description"
ORDER BY total_negative_revenue ASC;

-- Investigate negative revenue by description in December 2011
SELECT
    "Description",
    COUNT(*) AS negative_records,
    SUM("Revenue") AS total_negative_revenue
FROM stg_online_retail
WHERE "Revenue" < 0
  AND "InvoiceDate" >= '2011-12-01'
  AND "InvoiceDate" < '2012-01-01'
GROUP BY "Description"
ORDER BY total_negative_revenue ASC;

-- Inspect the original transactions for PAPER CRAFT, LITTLE BIRDIE
SELECT
    "InvoiceNo",
    "StockCode",
    "Description",
    "Quantity",
    "InvoiceDate",
    "UnitPrice",
    "Revenue"
FROM stg_online_retail
WHERE "InvoiceNo" IN ('581483', 'C581484')
ORDER BY "InvoiceDate" ASC;

-- Inspect all items in the original invoice
SELECT
    "InvoiceNo",
    "StockCode",
    "Description",
    "Quantity",
    "UnitPrice",
    "Revenue"
FROM stg_online_retail
WHERE "InvoiceNo" = '581483';

-- Identify transactions with unusually large absolute quantities
SELECT
    "InvoiceNo",
    "Description",
    "Quantity",
    ABS("Quantity") AS absolute_quantity
FROM stg_online_retail
WHERE ABS("Quantity") > 10000
ORDER BY absolute_quantity DESC;

-- Investigate transactions with unusually large quantities
SELECT
    "InvoiceNo",
    "StockCode",
    "Description",
    "Quantity",
    "InvoiceDate",
    "UnitPrice",
    "Revenue"
FROM stg_online_retail
WHERE "InvoiceNo" IN (
    '541431',
    'C541433',
    '578841'
)
ORDER BY "InvoiceDate" ASC;

-- Investigate all records for the unusual product
SELECT
    "InvoiceNo",
    "StockCode",
    "Description",
    "Quantity",
    "InvoiceDate",
    "UnitPrice",
    "Revenue"
FROM stg_online_retail
WHERE "StockCode" = '84826'
ORDER BY "InvoiceDate" ASC;

-- Identify the top 10 products by revenue
SELECT
    "StockCode",
    SUM("Revenue") AS total_revenue
FROM stg_online_retail
GROUP BY "StockCode"
ORDER BY total_revenue DESC
LIMIT 10;

-- Investigate DOT and POST stock codes
SELECT
    "StockCode",
    "Description",
    SUM("Revenue") AS total_revenue
FROM stg_online_retail
WHERE "StockCode" IN ('DOT','POST')
GROUP BY "StockCode", "Description"
ORDER BY total_revenue DESC;

-- Rank stock codes by revenue, excluding known postage codes
SELECT
    "StockCode",
    "Description",
    SUM("Revenue") AS total_revenue
FROM stg_online_retail
WHERE "StockCode" NOT IN ('DOT', 'POST')
GROUP BY "StockCode", "Description"
ORDER BY total_revenue DESC
LIMIT 10;

-- Find stock codes with multiple unique descriptions
SELECT
    "StockCode",
    COUNT(DISTINCT "Description") AS description_count
FROM stg_online_retail
GROUP BY "StockCode"
HAVING COUNT(DISTINCT "Description") > 1
ORDER BY description_count DESC;

-- Profile missing and empty product descriptions
SELECT
    "StockCode",
    COUNT(*) AS total_records,
    COUNT("Description") AS non_null_descriptions,
    COUNT(*) - COUNT("Description") AS null_descriptions,
    COUNT(
        CASE WHEN TRIM("Description") = '' THEN 1 END
    ) AS empty_descriptions
FROM stg_online_retail
GROUP BY "StockCode"
HAVING
    COUNT("Description") = 0
    OR COUNT(
        CASE WHEN TRIM("Description") = '' THEN 1 END
    ) > 0
ORDER BY null_descriptions DESC;


-- Investigate descriptions for StockCode 20713
SELECT
    "StockCode",
    "Description",
    "InvoiceDate",
    "Quantity",
    "UnitPrice"
FROM stg_online_retail
WHERE "StockCode" = '20713'
ORDER BY "InvoiceDate" ASC;

-- Count records for each description of StockCode 20713
SELECT
    "Description",
    COUNT("StockCode") AS record_count
FROM stg_online_retail
WHERE "StockCode" = '20713'
GROUP BY "Description"
ORDER BY record_count DESC;

-- Find alternative descriptions, including missing descriptions
SELECT
    "StockCode",
    "Description",
    "InvoiceDate"
FROM stg_online_retail
WHERE "StockCode" = '20713'
  AND (
      "Description" <> 'JUMBO BAG OWLS'
      OR "Description" IS NULL
  )
ORDER BY "InvoiceDate" ASC;

-- Investigate descriptions for StockCode 23084
SELECT
    "StockCode",
    "Description",
    "InvoiceDate",
    "Quantity",
    "UnitPrice"
FROM stg_online_retail
WHERE "StockCode" = '23084'
ORDER BY "InvoiceDate" ASC;

-- Count records for each description of StockCode 23084
SELECT
    "Description",
    COUNT("StockCode") AS record_count
FROM stg_online_retail
WHERE "StockCode" = '23084'
GROUP BY "Description"
ORDER BY record_count DESC;

-- Investigate descriptions for StockCode 21830
SELECT
    "StockCode",
    "Description",
    "InvoiceDate",
    "Quantity",
    "UnitPrice"
FROM stg_online_retail
WHERE "StockCode" = '21830'
ORDER BY "InvoiceDate" ASC;

-- Count records for each description of StockCode 21830
SELECT
    "Description",
    COUNT("StockCode") AS record_count
FROM stg_online_retail
WHERE "StockCode" = '21830'
GROUP BY "Description"
ORDER BY record_count DESC;

-- Calculate description count for each stock code
SELECT
    *
FROM (
    SELECT
        "StockCode",
        COUNT(DISTINCT "Description") AS description_count
    FROM stg_online_retail
    GROUP BY "StockCode"
) AS description_summary;

-- Count stock codes by number of unique descriptions
SELECT
    description_count,
    COUNT(*) AS stock_code_count
FROM (
    SELECT
        "StockCode",
        COUNT(DISTINCT "Description") AS description_count
    FROM stg_online_retail
    GROUP BY "StockCode"
) AS description_summary
GROUP BY description_count
ORDER BY description_count ASC;

-- Identify the top 10 products by total quantity
SELECT
    "StockCode",
    SUM("Quantity") AS total_quantity
FROM stg_online_retail
GROUP BY "StockCode"
ORDER BY total_quantity DESC
LIMIT 10;

-- Identify the top 10 products by net quantity and description
SELECT
    "StockCode",
    "Description",
    SUM("Quantity") AS total_net_quantity
FROM stg_online_retail
GROUP BY
    "StockCode",
    "Description"
ORDER BY total_net_quantity DESC
LIMIT 10;

-- Identify products with negative net revenue
SELECT
    "StockCode",
    "Description",
    SUM("Revenue") AS total_revenue
FROM stg_online_retail
GROUP BY
    "StockCode",
    "Description"
HAVING SUM("Revenue") < 0
ORDER BY total_revenue ASC;