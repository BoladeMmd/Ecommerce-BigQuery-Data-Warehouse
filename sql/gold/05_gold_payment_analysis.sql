CREATE OR REPLACE TABLE
`dotted-marking-517322-j6.ecommerce_dw.gold_payment_analysis`
AS

SELECT
  payment_type,
  COUNT(*) AS total_transactions,
  COUNT(DISTINCT order_id) AS total_orders,
  ROUND(SUM(payment_value), 2) AS total_payment_value,
  ROUND(AVG(payment_value), 2) AS average_payment_value,
  ROUND(AVG(payment_installments), 2) AS average_installments
FROM
  `dotted-marking-517322-j6.ecommerce_dw.silver_order_payments`
GROUP BY
  payment_type;
