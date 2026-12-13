CREATE OR REPLACE TABLE
`dotted-marking-517322-j6.ecommerce_dw.silver_order_payments`
AS
SELECT
  order_id,
  payment_sequential,
  LOWER(TRIM(payment_type)) AS payment_type,
  payment_installments,
  payment_value
FROM
  `dotted-marking-517322-j6.ecommerce_dw.bronze_order_payments`
WHERE
  order_id IS NOT NULL
  AND payment_value >= 0
  AND payment_installments >= 0;
