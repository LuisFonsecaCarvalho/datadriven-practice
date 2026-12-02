WITH campaign_metric AS (
  SELECT
    ad_campaign,
    COUNT(impression_id) AS impressions,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(
      SUM(CASE WHEN clicked THEN 1 ELSE 0 END) * 100.0 / COUNT(impression_id), 
      1
    ) AS ctr
  FROM 
    ad_impressions
  GROUP BY ad_campaign
)
SELECT 
  ad_campaign,
  impressions,
  total_revenue,
  ctr
FROM 
  campaign_metric 
WHERE 
  impressions > 15
ORDER BY ctr DESC, total_revenue ASC;
