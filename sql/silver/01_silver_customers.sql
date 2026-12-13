
CREATE OR REPLACE TABLE
`dotted-marking-517322-j6.ecommerce_dw.silver_customers`
AS
SELECT
  customer_id,
  customer_unique_id,
  customer_zip_code_prefix,
  TRIM(LOWER(customer_city)) AS customer_city,
  UPPER(customer_state) AS customer_state
FROM
  `dotted-marking-517322-j6.ecommerce_dw.bronze_customers`
WHERE
  customer_id IS NOT NULL
  AND customer_unique_id IS NOT NULL;
