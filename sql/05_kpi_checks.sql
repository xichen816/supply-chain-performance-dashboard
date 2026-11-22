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