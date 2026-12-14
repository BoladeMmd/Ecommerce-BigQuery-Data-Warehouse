CREATE OR REPLACE TABLE
`dotted-marking-517322-j6.ecommerce_dw.gold_customer_performance`
AS

WITH customer_orders AS (
  SELECT
    o.customer_id,
    o.order_id,
    DATE(o.order_purchase_timestamp) AS order_date,
    o.order_status,
    SUM(i.price + i.freight_value) AS order_amount
  FROM
    `dotted-marking-517322-j6.ecommerce_dw.silver_orders` o
  LEFT JOIN
    `dotted-marking-517322-j6.ecommerce_dw.silver_order_items` i
  ON
    o.order_id = i.order_id
  GROUP BY
    o.customer_id,
    o.order_id,
    order_date,
    o.order_status
)

SELECT
  c.customer_id,
  c.customer_unique_id,
  c.customer_city,
  c.customer_state,
  COUNT(co.order_id) AS total_orders,
  COUNTIF(co.order_status = 'delivered') AS delivered_orders,
  ROUND(SUM(COALESCE(co.order_amount, 0)), 2) AS total_spent,
  ROUND(AVG(co.order_amount), 2) AS average_order_value
FROM
  `dotted-marking-517322-j6.ecommerce_dw.silver_customers` c
LEFT JOIN
  customer_orders co
ON
  c.customer_id = co.customer_id
GROUP BY
  c.customer_id,
  c.customer_unique_id,
  c.customer_city,
  c.customer_state;
