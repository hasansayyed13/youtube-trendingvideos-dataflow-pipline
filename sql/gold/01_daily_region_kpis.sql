CREATE OR REPLACE VIEW gold_layer.daily_region_kpis AS
SELECT
     region_code,
	 CAST(ingested_at AS  DATE) AS report_date,
     COUNT(DISTINCT video_id) AS total_videos,
     COALESCE(SUM(video_views),0) AS total_views,
     COALESCE(SUM(video_likes),0)AS total_likes,
     COALESCE(SUM(comment_count),0) AS total_comments
FROM silver_layer.silver_youtube
Group by
region_code,CAST(ingested_at AS  DATE);