
CREATE OR REPLACE TABLE
`dotted-marking-517322-j6.ecommerce_dw.silver_orders`
AS
SELECT
  order_id,
  customer_id,
  LOWER(TRIM(order_status)) AS order_status,
  order_purchase_timestamp,
  order_approved_at,
  order_delivered_carrier_date,
  order_delivered_customer_date,
  order_estimated_delivery_date
FROM
  `dotted-marking-517322-j6.ecommerce_dw.bronze_orders`
WHERE
  order_id IS NOT NULL
  AND customer_id IS NOT NULL
  AND order_purchase_timestamp IS NOT NULL;
