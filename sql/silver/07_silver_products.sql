CREATE OR REPLACE TABLE
`dotted-marking-517322-j6.ecommerce_dw.silver_products`
AS
SELECT
  product_id,
  TRIM(LOWER(product_category_name)) AS product_category_name,
  product_name_lenght AS product_name_length,
  product_description_lenght AS product_description_length,
  product_photos_qty,
  product_weight_g,
  product_length_cm,
  product_height_cm,
  product_width_cm
FROM
  `dotted-marking-517322-j6.ecommerce_dw.bronze_products`
WHERE
  product_id IS NOT NULL;
