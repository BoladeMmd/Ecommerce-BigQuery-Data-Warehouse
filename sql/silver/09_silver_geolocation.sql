CREATE OR REPLACE TABLE
`dotted-marking-517322-j6.ecommerce_dw.silver_geolocation`
AS
SELECT
  geolocation_zip_code_prefix,
  geolocation_lat,
  geolocation_lng,
  TRIM(LOWER(geolocation_city)) AS geolocation_city,
  UPPER(geolocation_state) AS geolocation_state
FROM
  `dotted-marking-517322-j6.ecommerce_dw.bronze_geolocation`
WHERE
  geolocation_zip_code_prefix IS NOT NULL
  AND geolocation_lat BETWEEN -90 AND 90
  AND geolocation_lng BETWEEN -180 AND 180;
