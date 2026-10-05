# Business Questions

1. Which regions/markets have the highest late-delivery rate?
   → late_delivery_risk, order_region, market (or equivalent)

2. How does profit margin vary by category and shipping mode?
   → order_profit_per_order, sales, category_name, shipping_mode

3. What's the trend in order-to-delivery cycle time over the data's date range?
   → days_for_shipping_real, days_for_shipment_scheduled, order_date_dateorders

4. Which categories/segments drive the most profit relative to order volume?
   → category_name, customer_segment, order_profit_per_order