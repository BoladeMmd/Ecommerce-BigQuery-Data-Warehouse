SELECT
  'orders_without_customer' AS check_name,
  COUNT(*) AS anomalies
FROM `dotted-marking-517322-j6.ecommerce_dw.silver_orders` o
LEFT JOIN `dotted-marking-517322-j6.ecommerce_dw.silver_customers` c
  ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL

UNION ALL

SELECT
  'items_without_order',
  COUNT(*)
FROM `dotted-marking-517322-j6.ecommerce_dw.silver_order_items` i
LEFT JOIN `dotted-marking-517322-j6.ecommerce_dw.silver_orders` o
  ON i.order_id = o.order_id
WHERE o.order_id IS NULL

UNION ALL

SELECT
  'items_without_product',
  COUNT(*)
FROM `dotted-marking-517322-j6.ecommerce_dw.silver_order_items` i
LEFT JOIN `dotted-marking-517322-j6.ecommerce_dw.silver_products` p
  ON i.product_id = p.product_id
WHERE p.product_id IS NULL

UNION ALL

SELECT
  'items_without_seller',
  COUNT(*)
FROM `dotted-marking-517322-j6.ecommerce_dw.silver_order_items` i
LEFT JOIN `dotted-marking-517322-j6.ecommerce_dw.silver_sellers` s
  ON i.seller_id = s.seller_id
WHERE s.seller_id IS NULL

UNION ALL

SELECT
  'payments_without_order',
  COUNT(*)
FROM `dotted-marking-517322-j6.ecommerce_dw.silver_order_payments` p
LEFT JOIN `dotted-marking-517322-j6.ecommerce_dw.silver_orders` o
  ON p.order_id = o.order_id
WHERE o.order_id IS NULL

UNION ALL

SELECT
  'reviews_without_order',
  COUNT(*)
FROM `dotted-marking-517322-j6.ecommerce_dw.silver_order_reviews` r
LEFT JOIN `dotted-marking-517322-j6.ecommerce_dw.silver_orders` o
  ON r.order_id = o.order_id
WHERE o.order_id IS NULL;
