-- Checks that the pipeline didn’t lose or alter data (row counts, control totals, date range)

SELECT 'raw_orders' AS tbl, COUNT(*) FROM raw_orders
UNION ALL SELECT 'clean_orders', COUNT(*) FROM clean_orders
UNION ALL SELECT 'fact_orders', COUNT(*) FROM fact_orders;

SELECT
    (SELECT SUM(sales) FROM fact_orders) AS raw_sales,
    (SELECT SUM(sales) FROM raw_orders) AS fact_sales;

SELECT MIN(date), MAX(date), COUNT(*) FROM dim_date;