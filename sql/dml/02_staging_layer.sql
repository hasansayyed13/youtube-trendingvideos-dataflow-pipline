INSERT INTO silver_layer.staging_silver_layer (
    video_id,
    published_at,
    channel_id,
    video_title,
    video_description,
    thumbnail_url,
    channeltitle,
    video_tags,
    category_id,
    video_views,
    video_likes,
    favorite_count,
    comment_count,
    video_etag,
    ingested_at,
    region_code,
    record_hash
)
WITH staging_records AS (
    SELECT
        COALESCE(video->>'id','') AS video_id,
        (video->'snippet'->>'publishedAt')::TIMESTAMPTZ AS published_at,
        video->'snippet'->>'channelId' AS channel_id,
        video->'snippet'->>'title' AS video_title,
        video->'snippet'->>'description' AS video_description,
        COALESCE(video->'snippet'->'thumbnails'->'high'->>'url','') AS thumbnail_url,
        video->'snippet'->>'channelTitle' AS channeltitle,
        ARRAY(
            SELECT jsonb_array_elements_text(
                NULLIF(video->'snippet'->'tags','null'::jsonb)
            )
        ) AS video_tags,
        (video->'snippet'->>'categoryId')::INT AS category_id,
        COALESCE((video->'statistics'->>'viewCount')::BIGINT,0) AS video_views,
        COALESCE((video->'statistics'->>'likeCount')::BIGINT,0) AS video_likes,
        COALESCE((video->'statistics'->>'favoriteCount')::BIGINT,0) AS favorite_count,
        COALESCE((video->'statistics'->>'commentCount')::BIGINT,0) AS comment_count,
        COALESCE(video->>'etag','') AS video_etag,
        ingested_at,
        region_code
    FROM bronze_layer.raw_youtube
    CROSS JOIN LATERAL jsonb_array_elements(payload->'items') AS video
)
SELECT
    c.*,
    MD5(
        (
            TO_JSONB(c)
            - 'ingested_at'
            - 'video_etag'
            - 'region_code'
        )::TEXT
    ) AS record_hash
FROM staging_records c;