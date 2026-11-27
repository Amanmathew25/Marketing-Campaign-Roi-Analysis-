-- Query 1: Which channel has the highest average ROI?
SELECT 
    Channel_Used,
    ROUND(AVG(ROI), 2) AS avg_roi,
    COUNT(*) AS total_campaigns
FROM marketing_campaigns
GROUP BY Channel_Used
ORDER BY avg_roi DESC;

-- Query 2: Average Acquisition Cost & Conversion Rate by Campaign Type
SELECT 
    Campaign_Type,
    ROUND(AVG(Acquisition_Cost), 2) AS avg_acquisition_cost,
    ROUND(AVG(Conversion_Rate), 4) AS avg_conversion_rate
FROM marketing_campaigns
GROUP BY Campaign_Type
ORDER BY avg_acquisition_cost ASC;

-- Query 3: Click-Through Rate (CTR) by Channel
SELECT 
    Channel_Used,
    SUM(Clicks) AS total_clicks,
    SUM(Impressions) AS total_impressions,
    ROUND((SUM(Clicks) * 100.0) / NULLIF(SUM(Impressions), 0), 2) AS ctr_percentage
FROM marketing_campaigns
GROUP BY Channel_Used
ORDER BY ctr_percentage DESC;

-- Query 4: Top Performing Customer Segments by ROI and Conversion Rate
SELECT 
    Customer_Segment,
    ROUND(AVG(ROI), 2) AS avg_roi,
    ROUND(AVG(Conversion_Rate), 4) AS avg_conversion_rate
FROM marketing_campaigns
GROUP BY Customer_Segment
ORDER BY avg_roi DESC;

-- Query 5: Monthly Campaign Performance Trends
SELECT 
    strftime('%Y-%m', Date) AS campaign_month,
    COUNT(*) AS total_campaigns,
    ROUND(AVG(ROI), 2) AS avg_roi,
    ROUND(AVG(Acquisition_Cost), 2) AS avg_cost
FROM marketing_campaigns
GROUP BY campaign_month
ORDER BY campaign_month ASC;

-- Query 6: Top 10 Most Profitable Individual Campaigns (High ROI, Low Cost)
SELECT 
    Campaign_ID,
    Company,
    Campaign_Type,
    Channel_Used,
    ROI,
    Acquisition_Cost,
    Conversion_Rate
FROM marketing_campaigns
ORDER BY ROI DESC, Acquisition_Cost ASC
LIMIT 10;

-- Query 7: Performance by Target Audience & Location
SELECT 
    Location,
    Target_Audience,
    COUNT(*) AS campaign_count,
    ROUND(AVG(ROI), 2) AS avg_roi,
    ROUND(AVG(Conversion_Rate), 4) AS avg_conversion_rate
FROM marketing_campaigns
GROUP BY Location, Target_Audience
ORDER BY avg_roi DESC
LIMIT 15;

-- Query 8: Impact of Campaign Duration on ROI and Engagement
SELECT 
    Duration,
    COUNT(*) AS total_campaigns,
    ROUND(AVG(ROI), 2) AS avg_roi,
    ROUND(AVG(Engagement_Score), 2) AS avg_engagement,
    ROUND(AVG(Acquisition_Cost), 2) AS avg_cost
FROM marketing_campaigns
GROUP BY Duration
ORDER BY Duration ASC;
