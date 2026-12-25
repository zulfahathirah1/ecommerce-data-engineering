-- Calculate positive, negative and net revenue
SELECT SUM("Revenue") as net_revenue, 
SUM(CASE WHEN "Revenue" >0 THEN "Revenue" ELSE 0 END) as positive_revenue, 
SUM (CASE WHEN "Revenue" <0 THEN "Revenue" ELSE 0 END) as negative_revenue 
FROM stg_online_retail;

-- Count positive and negative revenue records
SELECT
    COUNT(CASE WHEN "Revenue" > 0 THEN 1 END) AS positive_transactions,
    COUNT(CASE WHEN "Revenue" < 0 THEN 1 END) AS negative_transactions,
    COUNT(CASE WHEN "Revenue" = 0 THEN 1 END) AS zero_revenue_transactions
FROM stg_online_retail;

-- Calculate the percentage of negative revenue transactions
SELECT
    COUNT(CASE WHEN "Revenue" < 0 THEN 1 END) AS negative_transactions,
    COUNT(*) AS total_transactions,
    ROUND(
        COUNT(CASE WHEN "Revenue" < 0 THEN 1 END) * 100.0/ COUNT(*),2) AS negative_transaction_percentage
FROM stg_online_retail;

-- Calculate the percentage of positive revenue transactions
SELECT
    COUNT(CASE WHEN "Revenue" > 0 THEN 1 END) AS positive_transactions,
    COUNT(*) AS total_transactions,
    ROUND(
        COUNT(CASE WHEN "Revenue" > 0 THEN 1 END) * 100.0
        / COUNT(*),
        2
    ) AS poste_transaction_percentage
FROM stg_online_retail;

-- Count unique invoices by month
SELECT DATE_TRUNC('month', "InvoiceDate") AS month, COUNT(DISTINCT "InvoiceNo") AS invoice_count
FROM stg_online_retail
WHERE "InvoiceDate" >= '2011-11-01'
  AND "InvoiceDate" < '2012-01-01'
GROUP BY month
ORDER BY month ASC;

-- Calculate average revenue per invoice by month
SELECT DATE_TRUNC('month', "InvoiceDate") AS month,SUM("Revenue") / COUNT(DISTINCT "InvoiceNo") AS avg_revenue_per_invoice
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

-- Count negative revenue transactions by month
SELECT
    DATE_TRUNC('month', "InvoiceDate") AS month,
    COUNT(CASE WHEN "Revenue" < 0 THEN 1 END) AS negative_transactions
FROM stg_online_retail
WHERE "InvoiceDate" >= '2011-11-01'
  AND "InvoiceDate" < '2012-01-01'
GROUP BY month
ORDER BY month ASC;

-- average negative revenue per record
SELECT DATE_TRUNC('month', "InvoiceDate") AS month,
SUM(CASE WHEN "Revenue" < 0 THEN "Revenue" ELSE 0 END) /COUNT(CASE WHEN "Revenue" < 0 THEN 1 END) as avg_negative_per_record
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