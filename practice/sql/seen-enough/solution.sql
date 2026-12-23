with campaign_metric as(
  SELECT
    ad_campaign,
    COUNT(impression_id) as impressions,
    SUM(revenue) as total_revenue,
    ROUND(SUM(clicked) * 100.0 / COUNT(impression_id), 1) as ctr
  FROM 
    ad_impressions
  GROUP BY ad_campaign
)
SELECT 
  * 
FROM 
  campaign_metric 
WHERE 
  impressions > 15
ORDER BY ctr DESC, total_revenue ASC;
