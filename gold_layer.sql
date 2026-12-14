-- GOLD LAYER
-- Create an analytics-ready, row-level table for Power BI reporting.

CREATE OR REPLACE TABLE gold_marketplace_catalog AS
SELECT
    *,
    DATE_FORMAT(Submission_Date, 'yyyy-MM') AS Submission_Month,
    YEAR(Submission_Date) AS Submission_Year,
    MONTH(Submission_Date) AS Submission_Month_Number,
    CASE
        WHEN Review_Date IS NOT NULL AND Submission_Date IS NOT NULL
        THEN DATEDIFF(Review_Date, Submission_Date)
        ELSE NULL
    END AS Review_TAT_Days
FROM silver_marketplace_catalog;

-- Gold layer validation
SELECT COUNT(*) AS gold_record_count
FROM gold_marketplace_catalog;

SELECT *
FROM gold_marketplace_catalog
LIMIT 10;
