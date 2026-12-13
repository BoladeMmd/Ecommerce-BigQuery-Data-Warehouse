
CREATE OR REPLACE TABLE
`dotted-marking-517322-j6.ecommerce_dw.silver_category_translation`
AS
SELECT
  string_field_0 AS category_name,
  string_field_1 AS category_name_english
FROM
  `dotted-marking-517322-j6.ecommerce_dw.bronze_product_category`
WHERE
  string_field_0 IS NOT NULL
  AND string_field_1 IS NOT NULL;
