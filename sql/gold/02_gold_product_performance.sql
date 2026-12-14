CREATE OR REPLACE TABLE
`dotted-marking-517322-j6.ecommerce_dw.gold_product_performance`
AS

SELECT
  p.product_id,
  COALESCE(c.category_name_english, 'unknown') AS product_category,
  COUNT(DISTINCT i.order_id) AS total_orders,
  COUNT(*) AS units_sold,
  ROUND(SUM(i.price), 2) AS product_revenue,
  ROUND(AVG(i.price), 2) AS average_price,
  ROUND(SUM(i.freight_value), 2) AS total_freight
FROM
  `dotted-marking-517322-j6.ecommerce_dw.silver_order_items` i
INNER JOIN
  `dotted-marking-517322-j6.ecommerce_dw.silver_products` p
ON
  i.product_id = p.product_id
LEFT JOIN
  `dotted-marking-517322-j6.ecommerce_dw.silver_category_translation` c
ON
  p.product_category_name = c.category_name
GROUP BY
  p.product_id,
  product_category;
