CREATE OR REPLACE VIEW gold_layer.video_performance AS
SELECT
video_id,video_title,channel_id,region_code,category_id,
video_views,video_likes,comment_count,ingested_at,
DENSE_RANK() OVER(
PARTITION BY region_code
ORDER BY video_views DESC NULLS LAST) AS views_rank,

DENSE_RANK() OVER(
PARTITION BY region_code
ORDER BY video_likes DESC NULLS LAST) AS likes_rank,

DENSE_RANK() OVER(
PARTITION BY region_code
ORDER BY comment_count DESC NULLS LAST) AS comments_rank

FROM silver_layer.silver_youtube;