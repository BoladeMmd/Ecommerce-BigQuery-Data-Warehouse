CREATE OR REPLACE TABLE
`dotted-marking-517322-j6.ecommerce_dw.gold_review_analysis`
AS

SELECT
  review_score,
  COUNT(*) AS total_reviews,

  COUNTIF(review_score IN (4, 5)) AS positive_reviews,
  COUNTIF(review_score IN (1, 2)) AS negative_reviews,

  ROUND(AVG(review_score), 2) AS average_score,

  ROUND(
    SAFE_DIVIDE(
      COUNTIF(review_score IN (4, 5)),
      COUNT(*)
    ) * 100, 2
  ) AS satisfaction_rate

FROM
  `dotted-marking-517322-j6.ecommerce_dw.silver_order_reviews`

GROUP BY
  review_score
ORDER BY
  review_score;
