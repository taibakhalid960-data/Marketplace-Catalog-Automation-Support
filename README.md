 Marketplace Catalog Automation Support

An end-to-end Data Analytics project built using **Databricks, SQL, and Power BI** to analyze marketplace catalog quality, identify recurring listing errors, and uncover rule-based automation opportunities.

 Project Overview

This project analyzes 10,000 marketplace catalog records across Amazon, Flipkart, Noon, and Walmart.

The objective is to monitor listing quality, evaluate first-pass accuracy, track operational performance, and identify repetitive catalog errors that can potentially be addressed through automation.

 Technology Stack

- **Databricks:** Data ingestion and transformation
- **SQL:** Data cleaning, validation, and analysis
- **Power BI:** Interactive dashboard development
- **DAX:** KPI calculations and business metrics

 Data Architecture

Implemented a Medallion Architecture:

CSV Dataset → Bronze Layer → Silver Layer → Gold Layer → Power BI

 Bronze Layer
- Ingested raw marketplace catalog data.
- Preserved the original dataset for further processing.

 Silver Layer
- Cleaned and standardized catalog records.
- Applied data type conversions.
- Prepared structured data for analysis.
- Performed duplicate and null checks.

 Gold Layer
- Aggregated data by marketplace, category, country, and error type.
- Created business-ready metrics for reporting and analysis.

 Key Performance Indicators

- Total Listings
- First Pass Accuracy
- Automation Eligibility %
- Average Review Time
- Average QC Audit Score
- Total Escalations

Power BI Dashboard Features

- Top Catalog Error Types
- Passed vs. Failed Listings by Category
- Monthly Listing Submission Trend
- Marketplace-wise Listing Distribution
- Automation Eligibility Distribution
- Seller Escalation Analysis
- Interactive filters for Marketplace, Category, Country, Reviewer, and Date

Key Business Insights

- Analyzed 10,000 marketplace catalog records.
- Evaluated first-pass listing accuracy.
- Identified automation-eligible listings.
- Analyzed recurring catalog errors, including missing images and incorrect brand information.
- Monitored quality scores, review time, and seller escalations.

Business Objective

The analysis helps identify recurring catalog issues, prioritize rule-based validation opportunities, and support improvements in listing accuracy and operational efficiency.

 Project Structure

```text
marketplace-catalog-automation-support/
│
├── dataset/
│   └── Marketplace_Catalog_Automation_Enterprise_Dataset.csv
│
├── sql/
│   ├── bronze_layer.sql
│   ├── silver_layer.sql
│   ├── gold_layer.sql
│   └── business_analysis.sql
│
├── powerbi/
│   └── Marketplace_Catalog_Automation_Support.pbix
│
├── screenshots/
│   └── dashboard_overview.png
│
└── README.md
```

Skills Demonstrated

- Data Cleaning and Transformation
- SQL Querying and Aggregation
- Databricks Medallion Architecture
- Data Quality Analysis
- KPI Development
- Power BI Dashboarding
- DAX Measures
- Business Intelligence
- Operational Analytics

---


