CREATE OR REPLACE TABLE
`dotted-marking-517322-j6.ecommerce_dw.gold_daily_sales`
AS

WITH daily_orders AS (
  SELECT
    DATE(order_purchase_timestamp) AS sales_date,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNTIF(order_status = 'delivered') AS delivered_orders
  FROM
    `dotted-marking-517322-j6.ecommerce_dw.silver_orders`
  GROUP BY
    sales_date
),

daily_items AS (
  SELECT
    DATE(o.order_purchase_timestamp) AS sales_date,
    COUNT(*) AS total_items_sold,
    ROUND(SUM(i.price), 2) AS product_revenue,
    ROUND(SUM(i.freight_value), 2) AS freight_revenue
  FROM
    `dotted-marking-517322-j6.ecommerce_dw.silver_order_items` i
  INNER JOIN
    `dotted-marking-517322-j6.ecommerce_dw.silver_orders` o
  ON
    i.order_id = o.order_id
  GROUP BY
    sales_date
)

SELECT
  o.sales_date,
  o.total_orders,
  o.delivered_orders,
  COALESCE(i.total_items_sold, 0) AS total_items_sold,
  COALESCE(i.product_revenue, 0) AS product_revenue,
  COALESCE(i.freight_revenue, 0) AS freight_revenue,
  ROUND(
    COALESCE(i.product_revenue, 0) +
    COALESCE(i.freight_revenue, 0), 2
  ) AS total_revenue
FROM daily_orders o
LEFT JOIN daily_items i
  ON o.sales_date = i.sales_date;
