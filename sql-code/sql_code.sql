WITH aggregated AS (
  SELECT
    location_id,
    promotion,
    SUM(sales_in_thousands) AS total_sales
  FROM `tc-da-1.turing_data_analytics.wa_marketing_campaign`
  GROUP BY location_id, promotion
)
SELECT
  promotion,
  COUNT(*) AS total_locations,
  SUM(total_sales) AS total_sales,
  AVG(total_sales) AS mean_sales_per_location,
  STDDEV(total_sales) AS stddev_sales
FROM aggregated
GROUP BY promotion
ORDER BY promotion;