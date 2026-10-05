SELECT 'raw_orders' AS tbl, COUNT(*) FROM raw_orders
UNION ALL SELECT 'clean_orders', COUNT(*) FROM clean_orders
UNION ALL SELECT 'fact_orders', COUNT(*) FROM fact_orders;

SELECT SUM(sales) FROM fact_orders;
SELECT SUM(sales) FROM raw_orders;

SELECT MIN(date), MAX(date) FROM dim_date;