
SELECT
  COUNT(*) AS total_reviews,
  COUNT(DISTINCT TO_JSON_STRING(STRUCT(review_id, order_id))) AS unique_review_keys,
  COUNT(*) - COUNT(DISTINCT TO_JSON_STRING(STRUCT(review_id, order_id))) AS duplicate_keys
FROM
  `dotted-marking-517322-j6.ecommerce_dw.silver_order_reviews`;
