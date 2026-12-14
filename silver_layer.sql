-- SILVER LAYER
-- Standardize fields, convert dates, remove invalid listing IDs,
-- and keep one latest record per Listing_ID.

CREATE OR REPLACE TABLE silver_marketplace_catalog AS
WITH standardized AS (
    SELECT
        TRIM(Listing_ID) AS Listing_ID,
        TRIM(Seller_ID) AS Seller_ID,
        TRIM(Seller_Name) AS Seller_Name,
        TRIM(Marketplace) AS Marketplace,
        TRIM(Category) AS Category,
        TRIM(Product_Name) AS Product_Name,
        TO_DATE(Submission_Date, 'yyyy-MM-dd') AS Submission_Date,
        TO_DATE(Review_Date, 'yyyy-MM-dd') AS Review_Date,
        TRIM(Error_Type) AS Error_Type,
        TRIM(Error_Sub_Type) AS Error_Sub_Type,
        TRIM(Status) AS Status,
        TRIM(Reviewer) AS Reviewer,
        CAST(Manual_Review_Time_Min AS INT) AS Manual_Review_Time_Min,
        TRIM(Automation_Eligible) AS Automation_Eligible,
        TRIM(Automation_Success) AS Automation_Success,
        TRIM(First_Pass_Passed) AS First_Pass_Passed,
        TRIM(SLA_Status) AS SLA_Status,
        CAST(QC_Audit_Score AS INT) AS QC_Audit_Score,
        CAST(Seller_Rating AS DOUBLE) AS Seller_Rating,
        CAST(Escalation_Count AS INT) AS Escalation_Count,
        TRIM(Country) AS Country,
        Ingestion_Timestamp
    FROM bronze_marketplace_catalog
    WHERE Listing_ID IS NOT NULL
      AND TRIM(Listing_ID) <> ''
),
deduplicated AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY Listing_ID
            ORDER BY Review_Date DESC, Ingestion_Timestamp DESC
        ) AS row_num
    FROM standardized
)
SELECT
    Listing_ID,
    Seller_ID,
    Seller_Name,
    Marketplace,
    Category,
    Product_Name,
    Submission_Date,
    Review_Date,
    Error_Type,
    Error_Sub_Type,
    Status,
    Reviewer,
    Manual_Review_Time_Min,
    Automation_Eligible,
    Automation_Success,
    First_Pass_Passed,
    SLA_Status,
    QC_Audit_Score,
    Seller_Rating,
    Escalation_Count,
    Country,
    Ingestion_Timestamp
FROM deduplicated
WHERE row_num = 1;

-- Silver layer validation
SELECT
    COUNT(*) AS silver_record_count,
    COUNT(DISTINCT Listing_ID) AS distinct_listing_count,
    SUM(CASE WHEN Listing_ID IS NULL THEN 1 ELSE 0 END) AS null_listing_ids
FROM silver_marketplace_catalog;
