-- BUSINESS ANALYSIS QUERIES
-- Run these queries after creating gold_marketplace_catalog.

-- 1. Overall operational KPIs
SELECT
    COUNT(*) AS Total_Listings,
    ROUND(100.0 * AVG(CASE WHEN First_Pass_Passed = 'Yes' THEN 1.0 ELSE 0.0 END), 2)
        AS First_Pass_Accuracy_Pct,
    ROUND(100.0 * AVG(CASE WHEN Automation_Eligible = 'Yes' THEN 1.0 ELSE 0.0 END), 2)
        AS Automation_Eligible_Pct,
    ROUND(AVG(Manual_Review_Time_Min), 2) AS Average_Review_Time_Min,
    ROUND(AVG(QC_Audit_Score), 2) AS Average_QC_Audit_Score,
    SUM(Escalation_Count) AS Total_Escalations
FROM gold_marketplace_catalog;

-- 2. Most frequent catalog error types
SELECT
    Error_Type,
    COUNT(*) AS Listing_Count
FROM gold_marketplace_catalog
GROUP BY Error_Type
ORDER BY Listing_Count DESC;

-- 3. Listings by marketplace and status
SELECT
    Marketplace,
    Status,
    COUNT(*) AS Listing_Count
FROM gold_marketplace_catalog
GROUP BY Marketplace, Status
ORDER BY Marketplace, Listing_Count DESC;

-- 4. Monthly listing submission trend
SELECT
    Submission_Month,
    COUNT(*) AS Listing_Count
FROM gold_marketplace_catalog
GROUP BY Submission_Month
ORDER BY Submission_Month;

-- 5. Automation eligibility and success
SELECT
    Automation_Eligible,
    Automation_Success,
    COUNT(*) AS Listing_Count
FROM gold_marketplace_catalog
GROUP BY Automation_Eligible, Automation_Success
ORDER BY Automation_Eligible, Automation_Success;

-- 6. Seller-level escalation and quality summary
SELECT
    Seller_Name,
    SUM(Escalation_Count) AS Total_Escalations,
    ROUND(AVG(QC_Audit_Score), 2) AS Average_QC_Audit_Score,
    ROUND(AVG(Seller_Rating), 2) AS Average_Seller_Rating
FROM gold_marketplace_catalog
GROUP BY Seller_Name
ORDER BY Total_Escalations DESC;
