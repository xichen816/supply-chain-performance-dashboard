-- Reference numbers for validating the Power BI measures.
-- Run from psql: \i sql/05_kpi_checks.sql
-- Lateness is measured on delivered lines only: canceled shipments are
-- excluded (see notes/decisions.md).

-- 1. Headline KPIs

SELECT
  COUNT(*)                                                           AS order_lines,
  SUM(sales)                                                         AS total_sales,
  SUM(order_profit_per_order)                                        AS total_profit,
  SUM(order_profit_per_order) / SUM(sales)                           AS profit_margin,
  COUNT(*) FILTER (WHERE delivery_status <> 'Shipping canceled')     AS delivered_lines,
  COUNT(*) FILTER (WHERE late_delivery_risk = 1)                     AS late_lines,
  ROUND(100.0 * COUNT(*) FILTER (WHERE late_delivery_risk = 1)
        / COUNT(*) FILTER (WHERE delivery_status <> 'Shipping canceled'), 1) AS late_pct_delivered,
  ROUND(AVG(days_for_shipping_real)
        FILTER (WHERE delivery_status <> 'Shipping canceled'), 2)    AS avg_actual_days,
  ROUND(AVG(days_for_shipment_scheduled)
        FILTER (WHERE delivery_status <> 'Shipping canceled'), 2)    AS avg_sched_days
FROM fact_orders;

-- 2. How the late flag relates to delivery status and actual days
SELECT delivery_status,
       late_delivery_risk,
       COUNT(*) AS lines,
       ROUND(AVG(days_for_shipping_real), 2)      AS avg_actual,
       ROUND(AVG(days_for_shipment_scheduled), 2) AS avg_sched,
       COUNT(*) FILTER (WHERE days_for_shipping_real > days_for_shipment_scheduled) AS actual_gt_sched
FROM fact_orders
GROUP BY 1, 2
ORDER BY 1, 2;

-- 3. Late rate by region (delivered lines only)
SELECT order_region,
       COUNT(*) FILTER (WHERE delivery_status <> 'Shipping canceled') AS delivered,
       ROUND(100.0 * COUNT(*) FILTER (WHERE late_delivery_risk = 1)
             / COUNT(*) FILTER (WHERE delivery_status <> 'Shipping canceled'), 1) AS late_pct
FROM fact_orders
GROUP BY 1
ORDER BY 3 DESC;

-- 4. Late rate by shipping mode (delivered lines only)
SELECT shipping_mode,
       COUNT(*) FILTER (WHERE delivery_status <> 'Shipping canceled') AS delivered,
       ROUND(100.0 * COUNT(*) FILTER (WHERE late_delivery_risk = 1)
             / COUNT(*) FILTER (WHERE delivery_status <> 'Shipping canceled'), 1) AS late_pct
FROM fact_orders
GROUP BY 1
ORDER BY 3 DESC;

-- 5. Promised vs actual days by shipping mode (delivered lines only)
SELECT shipping_mode,
       ROUND(AVG(days_for_shipment_scheduled) FILTER (WHERE delivery_status <> 'Shipping canceled'), 2) AS avg_sched_days,
       ROUND(AVG(days_for_shipping_real) FILTER (WHERE delivery_status <> 'Shipping canceled'), 2) AS avg_actual_days,
       COUNT(*) FILTER (WHERE late_delivery_risk = 1) AS late_lines,
       ROUND(100.0 * COUNT(*) FILTER (WHERE late_delivery_risk = 1)
             / SUM(COUNT(*) FILTER (WHERE late_delivery_risk = 1)) OVER (), 1) AS pct_of_all_late
FROM fact_orders
GROUP BY 1
ORDER BY 2;

-- 6. Profit margin by category
SELECT p.category_name,
       COUNT(*) AS order_lines,
       ROUND((100.0 * SUM(f.order_profit_per_order) / SUM(f.sales))::numeric, 1) AS margin_pct
FROM fact_orders f
JOIN dim_product p USING (category_id)
GROUP BY 1
ORDER BY 3 DESC;

-- 7. Profit margin by shipping mode
SELECT shipping_mode,
       COUNT(*) AS order_lines,
       ROUND((100.0 * SUM(order_profit_per_order) / SUM(sales))::numeric, 1) AS margin_pct
FROM fact_orders
GROUP BY 1
ORDER BY 3 DESC;

-- 8. Monthly cycle time and late rate (delivered lines only)
SELECT DATE_TRUNC('month', order_date)::date AS month,
       COUNT(*) FILTER (WHERE delivery_status <> 'Shipping canceled') AS delivered,
       ROUND(AVG(days_for_shipping_real) FILTER (WHERE delivery_status <> 'Shipping canceled'), 2) AS avg_actual,
       ROUND(AVG(days_for_shipment_scheduled) FILTER (WHERE delivery_status <> 'Shipping canceled'), 2) AS avg_sched,
       ROUND(100.0 * COUNT(*) FILTER (WHERE late_delivery_risk = 1)
             / NULLIF(COUNT(*) FILTER (WHERE delivery_status <> 'Shipping canceled'), 0), 1) AS late_pct
FROM fact_orders
GROUP BY 1
ORDER BY 1;

-- 9. Top 15 categories by volume: share of lines vs share of profit
SELECT p.category_name,
       COUNT(*) AS order_lines,
       ROUND((100.0 * COUNT(*) / SUM(COUNT(*)) OVER ())::numeric, 1) AS pct_of_lines,
       ROUND((100.0 * SUM(f.order_profit_per_order)
              / SUM(SUM(f.order_profit_per_order)) OVER ())::numeric, 1) AS pct_of_profit
FROM fact_orders f
JOIN dim_product p USING (category_id)
GROUP BY 1
ORDER BY 2 DESC
LIMIT 15;