DROP TABLE IF EXISTS fact_orders;
DROP TABLE IF EXISTS dim_customer;
CREATE TABLE dim_customer AS
SELECT DISTINCT customer_id, customer_segment
FROM clean_orders;

DROP TABLE IF EXISTS dim_product;
CREATE TABLE dim_product AS
SELECT DISTINCT category_id, category_name
FROM clean_orders;

DROP TABLE IF EXISTS dim_date;
CREATE TABLE dim_date AS
SELECT
    d::date                      AS date,
    EXTRACT(YEAR FROM d)::int    AS year,
    EXTRACT(QUARTER FROM d)::int AS quarter,
    EXTRACT(MONTH FROM d)::int   AS month,
    TRIM(TO_CHAR(d, 'Month'))          AS month_name,
    TRIM(TO_CHAR(d, 'Day'))            AS weekday_name
FROM generate_series(
    (SELECT MIN(order_date)::date FROM clean_orders),
    (SELECT MAX(shipping_date)::date FROM clean_orders),
    interval '1 day'
) AS d;

DROP TABLE IF EXISTS fact_orders;
CREATE TABLE fact_orders AS
SELECT
    order_item_id, order_id, customer_id, category_id,
    order_date::date AS order_date,
    shipping_date::date AS shipping_date,
    sales, order_profit_per_order, order_item_quantity, order_item_discount,
    shipping_mode, delivery_status, order_region, market,
    late_delivery_risk, days_for_shipping_real, days_for_shipment_scheduled
FROM clean_orders;

ALTER TABLE dim_customer ADD PRIMARY KEY (customer_id);
ALTER TABLE dim_product  ADD PRIMARY KEY (category_id);
ALTER TABLE dim_date     ADD PRIMARY KEY (date);
ALTER TABLE fact_orders  ADD PRIMARY KEY (order_item_id);
ALTER TABLE fact_orders  ADD FOREIGN KEY (customer_id) REFERENCES dim_customer(customer_id);
ALTER TABLE fact_orders  ADD FOREIGN KEY (category_id) REFERENCES dim_product(category_id);
ALTER TABLE fact_orders  ADD FOREIGN KEY (order_date)  REFERENCES dim_date(date);