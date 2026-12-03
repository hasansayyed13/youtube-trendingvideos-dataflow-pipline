INSERT INTO silver_layer.silver_youtube AS s
(
    video_id,
    published_at,
    channel_id,
    video_title,
    video_description,
    thumbnail_url,
    channelTitle,
    video_tags,
    category_Id,
    video_views,
    video_likes,
    favorite_count,
    comment_Count,
    video_etag,
    ingested_at,
    record_hash,
    region_code
)
SELECT DISTINCT ON (video_id)
    video_id,
    published_at,
    channel_id,
    video_title,
    video_description,
    thumbnail_url,
    channelTitle,
    video_tags,
    category_Id,
    video_views,
    video_likes,
    favorite_count,
    comment_count,
    video_etag,
    ingested_at,
    record_hash,
    region_code
FROM silver_layer.staging_silver_layer
ORDER BY video_id, ingested_at DESC

ON CONFLICT (video_id)
DO UPDATE
SET
    video_title       = EXCLUDED.video_title,
    video_description = EXCLUDED.video_description,
    category_Id       = EXCLUDED.category_Id,
    video_views       = EXCLUDED.video_views,
    video_likes       = EXCLUDED.video_likes,
    comment_Count     = EXCLUDED.comment_Count,
    record_hash       = EXCLUDED.record_hash,
    ingested_at       = EXCLUDED.ingested_at
WHERE
    s.record_hash IS DISTINCT FROM EXCLUDED.record_hash
    AND EXCLUDED.ingested_at >= s.ingested_at;

TRUNCATE TABLE silver_layer.staging_silver_layer;