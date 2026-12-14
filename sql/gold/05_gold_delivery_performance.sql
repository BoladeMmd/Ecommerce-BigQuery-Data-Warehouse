CREATE OR REPLACE TABLE
`dotted-marking-517322-j6.ecommerce_dw.gold_delivery_performance`
AS

SELECT
  c.customer_state,
  COUNT(*) AS total_orders,
  COUNTIF(o.order_status = 'delivered') AS delivered_orders,

  COUNTIF(
    o.order_status = 'delivered'
    AND o.order_delivered_customer_date >
        o.order_estimated_delivery_date
  ) AS late_deliveries,

  ROUND(
    AVG(
      IF(
        o.order_status = 'delivered',
        TIMESTAMP_DIFF(
          o.order_delivered_customer_date,
          o.order_purchase_timestamp,
          DAY
        ),
        NULL
      )
    ), 2
  ) AS average_delivery_days,

  ROUND(
    SAFE_DIVIDE(
      COUNTIF(
        o.order_status = 'delivered'
        AND o.order_delivered_customer_date <=
            o.order_estimated_delivery_date
      ),
      COUNTIF(o.order_status = 'delivered')
    ) * 100, 2
  ) AS on_time_delivery_rate

FROM
  `dotted-marking-517322-j6.ecommerce_dw.silver_orders` o
INNER JOIN
  `dotted-marking-517322-j6.ecommerce_dw.silver_customers` c
ON
  o.customer_id = c.customer_id

GROUP BY
  c.customer_state;
