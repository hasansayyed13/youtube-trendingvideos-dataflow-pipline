CREATE TABLE IF NOT EXISTS silver_layer.staging_silver_layer (
    video_id TEXT,
    published_at TIMESTAMPTZ,
    channel_id TEXT,
    video_title TEXT,
    video_description TEXT,
    thumbnail_url TEXT,
    channeltitle TEXT,
    video_tags TEXT[],
    category_id INT,
    video_views BIGINT,
    video_likes BIGINT,
    favorite_count BIGINT,
    comment_count BIGINT,
    video_etag TEXT,
    ingested_at TIMESTAMPTZ,
    region_code TEXT,
    record_hash TEXT
);

CREATE TABLE IF NOT EXISTS silver_layer.silver_youtube(
video_id TEXT PRIMARY KEY,
published_at TIMESTAMPTZ NOT NULL,
channel_id TEXT NOT NULL,
video_title TEXT NOT NULL,
video_description TEXT,
thumbnail_url TEXT,
channelTitle TEXT,
video_tags TEXT[],
category_Id INT NOT NULL,
video_views BIGINT CHECK(video_views>=0),
video_likes BIGINT CHECK(video_likes>=0),
favorite_count BIGINT CHECK(favorite_count>=0),
comment_count BIGINT CHECK(comment_count>=0),
video_etag TEXT,
ingested_at TIMESTAMP,
record_hash TEXT,
region_code CHAR(5)
);
