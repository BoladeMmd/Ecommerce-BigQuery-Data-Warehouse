WITH quality_checks AS (

  SELECT
    'sellers' AS table_name,
    COUNT(*) AS total_rows,
    COUNT(DISTINCT seller_id) AS unique_keys
  FROM `dotted-marking-517322-j6.ecommerce_dw.silver_sellers`

  UNION ALL

  SELECT
    'order_items',
    COUNT(*),
    COUNT(DISTINCT TO_JSON_STRING(STRUCT(order_id, order_item_id)))
  FROM `dotted-marking-517322-j6.ecommerce_dw.silver_order_items`

  UNION ALL

  SELECT
    'order_payments',
    COUNT(*),
    COUNT(DISTINCT TO_JSON_STRING(STRUCT(order_id, payment_sequential)))
  FROM `dotted-marking-517322-j6.ecommerce_dw.silver_order_payments`

  UNION ALL

  SELECT
    'order_reviews',
    COUNT(*),
    COUNT(DISTINCT TO_JSON_STRING(STRUCT(review_id, order_id)))
  FROM `dotted-marking-517322-j6.ecommerce_dw.silver_order_reviews`

)

SELECT
  table_name,
  total_rows,
  unique_keys,
  total_rows - unique_keys AS duplicate_keys
FROM quality_checks
ORDER BY table_name;
