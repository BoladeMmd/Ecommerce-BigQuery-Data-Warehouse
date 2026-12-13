CREATE OR REPLACE TABLE
`dotted-marking-517322-j6.ecommerce_dw.silver_order_reviews`
AS
SELECT
  review_id,
  order_id,
  review_score,
  TRIM(review_comment_title) AS review_comment_title,
  TRIM(review_comment_message) AS review_comment_message,
  review_creation_date,
  review_answer_timestamp
FROM
  `dotted-marking-517322-j6.ecommerce_dw.bronze_order_reviews`
WHERE
  review_id IS NOT NULL
  AND order_id IS NOT NULL
  AND review_score BETWEEN 1 AND 5;
