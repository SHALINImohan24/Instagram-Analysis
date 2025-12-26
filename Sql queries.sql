SELECT *
FROM instagram_posts
WHERE reach > 0
  AND impressions > 0;
 
SELECT
  COUNT(*) AS total_posts,
  ROUND(AVG(engagement_rate),2) AS avg_engagement_rate,
  SUM(reach) AS total_reach,
  SUM(impressions) AS total_impressions
FROM instagram_posts
WHERE reach > 0;

SELECT
  media_type,
  COUNT(*) AS post_count,
  ROUND(AVG(likes),0) AS avg_likes,
  ROUND(AVG(engagement_rate),2) AS avg_engagement
FROM instagram_posts
WHERE reach > 0
GROUP BY media_type
ORDER BY avg_engagement DESC;

SELECT
  CASE
    WHEN caption_length < 50 THEN 'Short'
    WHEN caption_length BETWEEN 50 AND 150 THEN 'Medium'
    ELSE 'Long'
  END AS caption_type,
  COUNT(*) AS posts,
  ROUND(AVG(engagement_rate),2) AS avg_engagement
FROM instagram_posts
WHERE reach > 0
GROUP BY caption_type
ORDER BY avg_engagement DESC;

SELECT
  CASE
    WHEN hashtags_count = 0 THEN 'No Hashtags'
    WHEN hashtags_count BETWEEN 1 AND 5 THEN 'Low'
    WHEN hashtags_count BETWEEN 6 AND 10 THEN 'Medium'
    ELSE 'High'
  END AS hashtag_usage,
  ROUND(AVG(engagement_rate),2) AS avg_engagement
FROM instagram_posts
GROUP BY hashtag_usage
ORDER BY avg_engagement DESC;

SELECT
  traffic_source,
  COUNT(*) AS posts,
  ROUND(AVG(engagement_rate),2) AS avg_engagement
FROM instagram_posts
GROUP BY traffic_source
ORDER BY avg_engagement DESC;

SELECT
  post_id,
  media_type,
  engagement_rate,
  reach,
  likes
FROM instagram_posts
WHERE reach > 0
ORDER BY engagement_rate DESC
LIMIT 10;

SELECT
  media_type,
  ROUND(AVG(followers_gained),2) AS avg_followers_gained
FROM instagram_posts
GROUP BY media_type
ORDER BY avg_followers_gained DESC;

SELECT COUNT(*) FROM instagram_posts;
SELECT MIN(likes), MAX(likes), AVG(likes) FROM instagram_posts;
SELECT media_type, COUNT(*) 
FROM instagram_posts 
GROUP BY media_type;

-- Engagement by media type
SELECT media_type, AVG(engagement_rate)
FROM instagram_posts
GROUP BY media_type;

-- Content category performance
SELECT content_category, AVG(likes), AVG(reach)
FROM instagram_posts
GROUP BY content_category;

-- Traffic source impact
SELECT traffic_source, AVG(reach)
FROM instagram_posts
GROUP BY traffic_source;

