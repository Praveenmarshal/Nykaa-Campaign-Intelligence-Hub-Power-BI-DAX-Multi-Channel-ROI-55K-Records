-- ============================================================
-- NYKAA CAMPAIGN DATA ANALYSIS - SQL QUERIES
-- Dataset: 55,555 records | 20 columns | 2024-2025
-- ============================================================

-- ============================================================
-- 1. OVERVIEW: Total Campaign Performance Summary
-- ============================================================
SELECT
    COUNT(Campaign_ID)                        AS Total_Campaigns,
    SUM(Impressions)                          AS Total_Impressions,
    SUM(Clicks)                               AS Total_Clicks,
    SUM(Leads)                                AS Total_Leads,
    SUM(Conversions)                          AS Total_Conversions,
    SUM(Revenue)                              AS Total_Revenue,
    ROUND(AVG(ROI), 4)                        AS Avg_ROI,
    ROUND(AVG(CTR) * 100, 2)                  AS Avg_CTR_Pct,
    ROUND(AVG(Conversion_Rate) * 100, 2)      AS Avg_Conversion_Rate_Pct,
    ROUND(AVG(Engagement_Score), 2)           AS Avg_Engagement_Score
FROM clean_nykaa_campaign_data;


-- ============================================================
-- 2. CAMPAIGN TYPE ANALYSIS: Revenue & Performance by Type
-- ============================================================
SELECT
    Campaign_Type,
    COUNT(Campaign_ID)                           AS Num_Campaigns,
    SUM(Revenue)                                 AS Total_Revenue,
    ROUND(AVG(Revenue), 2)                       AS Avg_Revenue,
    ROUND(AVG(ROI), 4)                           AS Avg_ROI,
    ROUND(AVG(CTR) * 100, 2)                     AS Avg_CTR_Pct,
    ROUND(AVG(Conversion_Rate) * 100, 2)         AS Avg_Conversion_Rate_Pct,
    ROUND(AVG(Engagement_Score), 2)              AS Avg_Engagement_Score,
    SUM(Conversions)                             AS Total_Conversions,
    ROUND(SUM(Revenue) * 100.0 / SUM(SUM(Revenue)) OVER (), 2) AS Revenue_Share_Pct
FROM clean_nykaa_campaign_data
GROUP BY Campaign_Type
ORDER BY Total_Revenue DESC;


-- ============================================================
-- 3. CHANNEL PERFORMANCE: ROI & CTR by Channel Used
--    (Uses primary channel extracted from Channel_Used field)
-- ============================================================
SELECT
    Channel_Used,
    COUNT(Campaign_ID)                           AS Num_Campaigns,
    ROUND(AVG(ROI), 4)                           AS Avg_ROI,
    ROUND(AVG(CTR) * 100, 2)                     AS Avg_CTR_Pct,
    ROUND(AVG(Conversion_Rate) * 100, 2)         AS Avg_Conversion_Rate_Pct,
    SUM(Revenue)                                 AS Total_Revenue,
    ROUND(AVG(Acquisition_Cost), 2)              AS Avg_Acquisition_Cost
FROM clean_nykaa_campaign_data
GROUP BY Channel_Used
ORDER BY Avg_ROI DESC
LIMIT 20;


-- ============================================================
-- 4. TARGET AUDIENCE ANALYSIS
-- ============================================================
SELECT
    Target_Audience,
    COUNT(Campaign_ID)                           AS Num_Campaigns,
    ROUND(AVG(Revenue), 2)                       AS Avg_Revenue,
    SUM(Revenue)                                 AS Total_Revenue,
    ROUND(AVG(CTR) * 100, 2)                     AS Avg_CTR_Pct,
    ROUND(AVG(Conversion_Rate) * 100, 2)         AS Avg_Conversion_Rate_Pct,
    ROUND(AVG(ROI), 4)                           AS Avg_ROI,
    ROUND(AVG(Engagement_Score), 2)              AS Avg_Engagement
FROM clean_nykaa_campaign_data
GROUP BY Target_Audience
ORDER BY Avg_Revenue DESC;


-- ============================================================
-- 5. MONTHLY REVENUE TREND (Time Series)
-- ============================================================
SELECT
    Year,
    Month,
    COUNT(Campaign_ID)                           AS Num_Campaigns,
    SUM(Revenue)                                 AS Monthly_Revenue,
    ROUND(AVG(ROI), 4)                           AS Avg_ROI,
    ROUND(AVG(CTR) * 100, 2)                     AS Avg_CTR_Pct,
    SUM(Conversions)                             AS Total_Conversions,
    SUM(Impressions)                             AS Total_Impressions
FROM clean_nykaa_campaign_data
GROUP BY Year, Month
ORDER BY Year ASC, Month ASC;


-- ============================================================
-- 6. LANGUAGE-WISE CAMPAIGN PERFORMANCE
-- ============================================================
SELECT
    Language,
    COUNT(Campaign_ID)                           AS Num_Campaigns,
    ROUND(AVG(Revenue), 2)                       AS Avg_Revenue,
    SUM(Revenue)                                 AS Total_Revenue,
    ROUND(AVG(ROI), 4)                           AS Avg_ROI,
    ROUND(AVG(Engagement_Score), 2)              AS Avg_Engagement_Score,
    ROUND(AVG(CTR) * 100, 2)                     AS Avg_CTR_Pct,
    ROUND(AVG(Acquisition_Cost), 2)              AS Avg_Acquisition_Cost
FROM clean_nykaa_campaign_data
GROUP BY Language
ORDER BY Avg_Revenue DESC;


-- ============================================================
-- 7. CUSTOMER SEGMENT PERFORMANCE
-- ============================================================
SELECT
    Customer_Segment,
    COUNT(Campaign_ID)                           AS Num_Campaigns,
    SUM(Revenue)                                 AS Total_Revenue,
    ROUND(AVG(Revenue), 2)                       AS Avg_Revenue,
    ROUND(AVG(ROI), 4)                           AS Avg_ROI,
    ROUND(AVG(Conversion_Rate) * 100, 2)         AS Avg_Conversion_Rate_Pct,
    ROUND(AVG(Acquisition_Cost), 2)              AS Avg_Acquisition_Cost,
    SUM(Leads)                                   AS Total_Leads,
    SUM(Conversions)                             AS Total_Conversions
FROM clean_nykaa_campaign_data
GROUP BY Customer_Segment
ORDER BY Total_Revenue DESC;


-- ============================================================
-- 8. CAMPAIGN DURATION vs. ROI ANALYSIS
-- ============================================================
SELECT
    CASE
        WHEN Duration BETWEEN 5  AND 10 THEN '5-10 Days (Short)'
        WHEN Duration BETWEEN 11 AND 20 THEN '11-20 Days (Medium)'
        WHEN Duration BETWEEN 21 AND 30 THEN '21-30 Days (Long)'
    END                                          AS Duration_Bucket,
    COUNT(Campaign_ID)                           AS Num_Campaigns,
    ROUND(AVG(ROI), 4)                           AS Avg_ROI,
    ROUND(AVG(Revenue), 2)                       AS Avg_Revenue,
    ROUND(AVG(CTR) * 100, 2)                     AS Avg_CTR_Pct,
    ROUND(AVG(Conversion_Rate) * 100, 2)         AS Avg_Conversion_Rate_Pct,
    ROUND(AVG(Engagement_Score), 2)              AS Avg_Engagement_Score
FROM clean_nykaa_campaign_data
GROUP BY Duration_Bucket
ORDER BY Avg_ROI DESC;


-- ============================================================
-- 9. TOP 10 HIGHEST-REVENUE CAMPAIGNS
-- ============================================================
SELECT
    Campaign_ID,
    Campaign_Type,
    Channel_Used,
    Target_Audience,
    Language,
    Revenue,
    ROI,
    CTR,
    Conversion_Rate,
    Engagement_Score,
    Duration
FROM clean_nykaa_campaign_data
ORDER BY Revenue DESC
LIMIT 10;


-- ============================================================
-- 10. ACQUISITION COST vs. REVENUE EFFICIENCY
--     (Cost efficiency = Revenue / Acquisition_Cost)
-- ============================================================
SELECT
    Campaign_Type,
    ROUND(AVG(Acquisition_Cost), 2)              AS Avg_Acquisition_Cost,
    ROUND(AVG(Revenue), 2)                       AS Avg_Revenue,
    ROUND(AVG(Revenue) / NULLIF(AVG(Acquisition_Cost), 0), 2) AS Revenue_Per_Cost,
    ROUND(AVG(ROI), 4)                           AS Avg_ROI
FROM clean_nykaa_campaign_data
GROUP BY Campaign_Type
ORDER BY Revenue_Per_Cost DESC;


-- ============================================================
-- 11. CAMPAIGN TYPE × TARGET AUDIENCE CROSS-TAB
-- ============================================================
SELECT
    Campaign_Type,
    Target_Audience,
    COUNT(Campaign_ID)                           AS Num_Campaigns,
    ROUND(AVG(Revenue), 2)                       AS Avg_Revenue,
    ROUND(AVG(ROI), 4)                           AS Avg_ROI,
    ROUND(AVG(CTR) * 100, 2)                     AS Avg_CTR_Pct
FROM clean_nykaa_campaign_data
GROUP BY Campaign_Type, Target_Audience
ORDER BY Campaign_Type, Avg_Revenue DESC;


-- ============================================================
-- 12. IMPRESSIONS TO CONVERSION FUNNEL
-- ============================================================
SELECT
    Campaign_Type,
    SUM(Impressions)                             AS Total_Impressions,
    SUM(Clicks)                                  AS Total_Clicks,
    SUM(Leads)                                   AS Total_Leads,
    SUM(Conversions)                             AS Total_Conversions,
    ROUND(SUM(Clicks)       * 100.0 / NULLIF(SUM(Impressions), 0), 2) AS Click_Rate_Pct,
    ROUND(SUM(Leads)        * 100.0 / NULLIF(SUM(Clicks), 0),       2) AS Lead_Rate_Pct,
    ROUND(SUM(Conversions)  * 100.0 / NULLIF(SUM(Leads), 0),        2) AS Conv_Rate_Pct
FROM clean_nykaa_campaign_data
GROUP BY Campaign_Type
ORDER BY Total_Conversions DESC;


-- ============================================================
-- 13. YEAR-OVER-YEAR COMPARISON (2024 vs 2025)
-- ============================================================
SELECT
    Year,
    COUNT(Campaign_ID)                           AS Num_Campaigns,
    SUM(Revenue)                                 AS Total_Revenue,
    ROUND(AVG(Revenue), 2)                       AS Avg_Revenue,
    ROUND(AVG(ROI), 4)                           AS Avg_ROI,
    ROUND(AVG(CTR) * 100, 2)                     AS Avg_CTR_Pct,
    ROUND(AVG(Conversion_Rate) * 100, 2)         AS Avg_Conversion_Rate_Pct,
    SUM(Impressions)                             AS Total_Impressions,
    SUM(Conversions)                             AS Total_Conversions
FROM clean_nykaa_campaign_data
GROUP BY Year
ORDER BY Year;


-- ============================================================
-- 14. ENGAGEMENT SCORE DISTRIBUTION BY CAMPAIGN TYPE
-- ============================================================
SELECT
    Campaign_Type,
    ROUND(MIN(Engagement_Score), 2)              AS Min_Engagement,
    ROUND(AVG(Engagement_Score), 2)              AS Avg_Engagement,
    ROUND(MAX(Engagement_Score), 2)              AS Max_Engagement,
    COUNT(CASE WHEN Engagement_Score >= 15 THEN 1 END) AS High_Engagement_Count,
    COUNT(CASE WHEN Engagement_Score BETWEEN 10 AND 14.99 THEN 1 END) AS Med_Engagement_Count,
    COUNT(CASE WHEN Engagement_Score < 10 THEN 1 END) AS Low_Engagement_Count
FROM clean_nykaa_campaign_data
GROUP BY Campaign_Type
ORDER BY Avg_Engagement DESC;


-- ============================================================
-- 15. BEST PERFORMING CAMPAIGN TYPE PER AUDIENCE (WINDOW FN)
-- ============================================================
WITH ranked AS (
    SELECT
        Target_Audience,
        Campaign_Type,
        ROUND(AVG(Revenue), 2)    AS Avg_Revenue,
        ROUND(AVG(ROI), 4)        AS Avg_ROI,
        ROW_NUMBER() OVER (
            PARTITION BY Target_Audience
            ORDER BY AVG(Revenue) DESC
        ) AS rn
    FROM clean_nykaa_campaign_data
    GROUP BY Target_Audience, Campaign_Type
)
SELECT
    Target_Audience,
    Campaign_Type                                AS Best_Campaign_Type,
    Avg_Revenue,
    Avg_ROI
FROM ranked
WHERE rn = 1
ORDER BY Avg_Revenue DESC;
