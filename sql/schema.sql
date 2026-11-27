-- Marketing Campaign ROI Analysis
-- Database: marketing_campaign.db
-- Table: marketing_campaigns
-- Source: Cleaned marketing campaign dataset
-- Purpose: Analyze campaign performance, ROI, channels,
-- customer segments, costs, clicks, impressions and trends.

CREATE TABLE "marketing_campaigns" (
"Campaign_ID" INTEGER,
  "Company" TEXT,
  "Campaign_Type" TEXT,
  "Target_Audience" TEXT,
  "Duration" REAL,
  "Channel_Used" TEXT,
  "Conversion_Rate" REAL,
  "Acquisition_Cost" REAL,
  "ROI" REAL,
  "Location" TEXT,
  "Language" TEXT,
  "Clicks" INTEGER,
  "Impressions" INTEGER,
  "Engagement_Score" INTEGER,
  "Customer_Segment" TEXT,
  "Date" TEXT
);
