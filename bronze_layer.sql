-- BRONZE LAYER
-- Source: marketplace_catalog (the table created from the uploaded CSV in Databricks)

CREATE OR REPLACE TABLE bronze_marketplace_catalog AS
SELECT
    *,
    current_timestamp() AS Ingestion_Timestamp
FROM marketplace_catalog;

-- Quick validation
SELECT COUNT(*) AS bronze_record_count
FROM bronze_marketplace_catalog;

SELECT *
FROM bronze_marketplace_catalog
LIMIT 10;
