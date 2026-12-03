INSERT INTO bronze_layer.raw_youtube(payload,region_code,total_count)
VALUES
     (
     CAST(:payload AS JSONB),
     :region_code,
     :total_count
);