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
        COUNT(CASE WHEN "Revenue" < 0 THEN 1 END) * 100.0
        / COUNT(*),
        2
    ) AS negative_transaction_percentage
FROM stg_online_retail;

-- Calculate the percentage of positive revenue transactions
SELECT
    COUNT(CASE WHEN "Revenue" > 0 THEN 1 END) AS positive_transactions,
    COUNT(*) AS total_transactions,
    ROUND(
        COUNT(CASE WHEN "Revenue" > 0 THEN 1 END) * 100.0
        / COUNT(*),
        2
    ) AS postive_transaction_percentage
FROM stg_online_retail;

-- Calculate the percentage of zero revenue transactions
SELECT
    COUNT(CASE WHEN "Revenue" = 0 THEN 1 END) AS zero_transactions,
    COUNT(*) AS total_transactions,
    ROUND(
        COUNT(CASE WHEN "Revenue" = 0 THEN 1 END) * 100.0
        / COUNT(*),
        2
    ) AS zero_transaction_percentage
FROM stg_online_retail;

-- Calculate net revenue by country
SELECT "Country", SUM("Revenue") as revenue 
FROM stg_online_retail 
GROUP BY "Country" 
ORDER BY revenue DESC;

-- Count unique invoices by country
SELECT "Country", COUNT(DISTINCT "InvoiceNo") as invoice 
FROM stg_online_retail 
GROUP BY "Country" 
ORDER BY invoice DESC;

-- Calculate average revenue per invoice by country
SELECT"Country", ROUND(SUM("Revenue") / COUNT(DISTINCT "InvoiceNo"),2) AS avg_revenue_per_invoice
FROM stg_online_retail
GROUP BY "Country"
ORDER BY avg_revenue_per_invoice DESC;

-- Calculate average revenue per customer by country
SELECT "Country", SUM("Revenue")/NULLIF(COUNT(DISTINCT "CustomerID"), 0) as avg_revenue_per_customer 
FROM stg_online_retail 
GROUP BY  "Country"
ORDER BY avg_revenue_per_customer DESC NULLS LAST;

-- Count unique customers by country
SELECT "Country", COUNT(DISTINCT "CustomerID") as unique_customer
FROM stg_online_retail 
GROUP BY "Country" 
ORDER BY unique_customer DESC;

-- Identify customers with more than one unique invoice
SELECT "CustomerID",COUNT(DISTINCT "InvoiceNo") AS invoice
FROM stg_online_retail
WHERE "CustomerID" IS NOT NULL
GROUP BY "CustomerID"
HAVING COUNT(DISTINCT "InvoiceNo") > 1
ORDER BY invoice DESC;

-- Calculate net revenue by customer
SELECT "CustomerID",SUM("Revenue") AS revenue
FROM stg_online_retail
WHERE "CustomerID" IS NOT NULL
GROUP BY "CustomerID"
ORDER BY revenue DESC;

-- Calculate monthly net revenue
SELECT DATE_TRUNC('month', "InvoiceDate") AS invoice_month, SUM("Revenue") AS revenue
FROM stg_online_retail
GROUP BY invoice_month
ORDER BY invoice_month ASC;