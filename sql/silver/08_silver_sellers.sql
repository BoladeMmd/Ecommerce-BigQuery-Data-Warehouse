CREATE OR REPLACE TABLE
`dotted-marking-517322-j6.ecommerce_dw.silver_sellers`
AS
SELECT
  seller_id,
  seller_zip_code_prefix,
  TRIM(LOWER(seller_city)) AS seller_city,
  UPPER(seller_state) AS seller_state
FROM
  `dotted-marking-517322-j6.ecommerce_dw.bronze_sellers`
WHERE
  seller_id IS NOT NULL;
