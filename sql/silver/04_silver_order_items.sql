CREATE OR REPLACE TABLE
`dotted-marking-517322-j6.ecommerce_dw.silver_order_items`
AS
SELECT
  order_id,
  order_item_id,
  product_id,
  seller_id,
  shipping_limit_date,
  price,
  freight_value
FROM
  `dotted-marking-517322-j6.ecommerce_dw.bronze_order_items`
WHERE
  order_id IS NOT NULL
  AND order_item_id IS NOT NULL
  AND product_id IS NOT NULL
  AND seller_id IS NOT NULL
  AND price >= 0
  AND freight_value >= 0;
