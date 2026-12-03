CREATE OR REPLACE VIEW gold_layer.category_performance AS
SELECT
    region_code,

    CASE category_id
        WHEN 1 THEN 'Film & Animation'
        WHEN 2 THEN 'Autos & Vehicles'
        WHEN 10 THEN 'Music'
        WHEN 15 THEN 'Pets & Animals'
        WHEN 17 THEN 'Sports'
        WHEN 18 THEN 'Short Movies'
        WHEN 19 THEN 'Travel & Events'
        WHEN 20 THEN 'Gaming'
        WHEN 21 THEN 'Videoblogging'
        WHEN 22 THEN 'People & Blogs'
        WHEN 23 THEN 'Comedy'
        WHEN 24 THEN 'Entertainment'
        WHEN 25 THEN 'News & Politics'
        WHEN 26 THEN 'Howto & Style'
        WHEN 27 THEN 'Education'
        WHEN 28 THEN 'Science & Technology'
        WHEN 29 THEN 'Nonprofits & Activism'
        WHEN 30 THEN 'Movies'
        WHEN 31 THEN 'Anime/Animation'
        WHEN 32 THEN 'Action/Adventure'
        WHEN 33 THEN 'Classics'
        WHEN 34 THEN 'Comedy'
        WHEN 35 THEN 'Documentary'
        WHEN 36 THEN 'Drama'
        WHEN 37 THEN 'Family'
        WHEN 38 THEN 'Foreign'
        WHEN 39 THEN 'Horror'
        WHEN 40 THEN 'Sci‑Fi/Fantasy'
        WHEN 41 THEN 'Thriller'
        WHEN 42 THEN 'Shorts'
        WHEN 43 THEN 'Shows'
        WHEN 44 THEN 'Trailers'
        ELSE 'Other'
    END AS category_name,

    category_id,
    COUNT(DISTINCT video_id) AS total_video,
    SUM(video_views) AS total_views,
    SUM(video_likes) AS total_likes,
    SUM(comment_count) AS total_comments,
    ROUND(AVG(video_views), 2) AS avg_views,
    ROUND(AVG(video_likes), 2) AS avg_likes,

    DENSE_RANK() OVER (
        PARTITION BY region_code
        ORDER BY SUM(video_views) DESC NULLS LAST
    ) AS category_rank,

    MAX(ingested_at) AS last_updated

FROM silver_layer.silver_youtube
GROUP BY
    region_code,
    category_id;