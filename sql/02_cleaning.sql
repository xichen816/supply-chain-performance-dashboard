DROP TABLE IF EXISTS clean_orders;

CREATE TABLE clean_orders AS
SELECT DISTINCT ON (order_item_id)
    order_id,
    order_item_id,
    order_customer_id,
    customer_id,
    order_profit_per_order,
    benefit_per_order,
    sales,
    order_item_quantity,
    order_item_discount,
    category_id,
    TRIM(category_name)      AS category_name,
    TRIM(customer_segment)   AS customer_segment,
    TRIM(shipping_mode)      AS shipping_mode,
    TRIM(delivery_status)    AS delivery_status,
    TRIM(order_region)       AS order_region,
    TRIM(market)              AS market,
    late_delivery_risk,
    days_for_shipping_real,
    days_for_shipment_scheduled,
    TO_TIMESTAMP(order_date_dateorders, 'MM/DD/YYYY HH24:MI')::timestamp    AS order_date,
    TO_TIMESTAMP(shipping_date_dateorders, 'MM/DD/YYYY HH24:MI')::timestamp AS shipping_date
FROM raw_orders
WHERE order_date_dateorders IS NOT NULL
  AND sales IS NOT NULL
ORDER BY order_item_id;