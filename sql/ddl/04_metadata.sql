
CREATE TABLE IF NOT EXISTS metadata.watermark(
pipline_name TEXT PRIMARY KEY,
last_processed_id BIGINT DEFAULT 0,
updated_at TIMESTAMP DEFAULT NOW()
)