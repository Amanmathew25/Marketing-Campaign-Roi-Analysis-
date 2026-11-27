# Marketing Campaign Performance & ROI Analysis

An end-to-end analytics project using **Python, SQL (SQLite) and Power BI** to evaluate marketing campaign
performance across channels, campaign types, customer segments and locations.

## Project Overview

This project analyses marketing campaign performance to understand which channels, campaign types and customer
segments perform better, identify campaigns that need further investigation, and highlight opportunities to improve
marketing effectiveness.

Python is used for data cleaning and exploratory analysis, SQL for business analysis, and Power BI for interactive
dashboards.

## Business Problem

The marketing team runs campaigns across multiple channels, campaign types, customer segments and locations, but
needs a clearer understanding of:

- Which marketing channels generate higher ROI?
- Which campaign types perform best?
- Which customer segments respond better to campaigns?
- Which campaigns have higher acquisition costs?
- Which campaigns receive high impressions but relatively low clicks?
- How does campaign duration relate to ROI?
- How does campaign performance change over time?
- Which campaigns require further investigation?

## Tools & Technologies

- **Python:** data cleaning and exploratory data analysis
- **Pandas / NumPy:** data manipulation
- **Matplotlib / Seaborn:** data visualisation
- **Jupyter Notebook:** analysis and documentation
- **SQL / SQLite:** data querying and business analysis
- **Power BI:** interactive dashboards
- **DAX:** measures and KPI calculations
- **Git & GitHub:** version control and project sharing

## Dataset

- **Source:** [Marketing Campaign Performance Dataset – Kaggle](https://www.kaggle.com/datasets/manishabhatt22/marketing-campaign-performance-dataset)
- **Records:** 200,000 campaigns (2021)
- **Channels:** Email, Facebook, Google Ads, Instagram, Website, YouTube
- **Campaign types:** Display, Email, Influencer, Search, Social Media
- **Customer segments:** Fashionistas, Foodies, Health & Wellness, Outdoor Adventurers, Tech Enthusiasts
- **Target audiences:** Men 18-24, Men 25-34, Women 25-34, Women 35-44, All Ages
- **Locations:** New York, Los Angeles, Chicago, Houston, Miami
- **Key metrics:** Impressions, Clicks, ROI, Conversion Rate, Acquisition Cost, Engagement Score

## Project Workflow

1. **Data cleaning:** prepared the dataset in Python (data types, missing values, duplicates, unusual values).
2. **Exploratory analysis:** examined performance across channels, campaign types, segments, locations and time.
3. **SQL analysis:** loaded the cleaned data into a SQLite `marketing_campaigns` table and answered 10 business
   questions using aggregations, `CASE` statements, CTEs, subqueries, date functions and window functions.
4. **KPI calculation:** calculated CTR from clicks and impressions, and analysed the dataset-provided ROI,
   conversion rate and acquisition cost.
5. **Power BI dashboard:** built a three-page interactive report.

## SQL Analysis

`sql/marketing_analysis.sql` covers questions such as:

- Average ROI by channel and campaign type
- Customer segments with stronger campaign performance
- Campaigns with high acquisition costs
- Campaigns with high impressions but low CTR
- Campaign duration vs ROI
- Monthly ROI trends
- Campaign ranking within each channel (window functions)
- Campaigns flagged for further investigation (CTEs and `CASE`)

## Power BI Dashboard

### 1. Executive Overview
Total campaigns, impressions, clicks, average ROI, CTR, channel performance and monthly trends.

![Executive Overview](screenshots/dashboard_1_executive_overview.png)

### 2. Campaign Performance
Campaign type comparison, acquisition cost vs ROI by channel, CTR, reach vs engagement, and a campaign
diagnostics table with ROI ranking. Filters: channel, campaign type, year and month.

![Campaign Performance](screenshots/dashboard_2_campaign_performance.png)

### 3. Customer Segmentation
ROI by customer segment and target audience, engagement score, impressions by location, a channel-by-segment
ROI matrix, and ROI vs conversion rate by target audience.

![Customer Segmentation](screenshots/dashboard_3_customer_segmentation.png)

## Key Findings

*Values below are read from the Power BI dashboards.*

### Overall performance
| Metric | Value |
|---|---|
| Total campaigns | 200,000 |
| Total impressions | ~1 billion |
| Total clicks | ~110 million |
| Overall CTR | 9.98% |
| Average ROI | 5.00 |
| Average acquisition cost | 12,504.39 |

### Channel performance
| Rank by ROI | Channel | Campaigns | Avg ROI | CTR | Avg Acquisition Cost |
|---|---|---|---|---|---|
| 1 | Facebook | 32,819 | 5.02 | 9.98% | 12,510.90 |
| 2 | Website | 33,360 | 5.01 | 10.02% | 12,487.81 |
| 3 | Google Ads | 33,438 | 5.00 | 9.91% | 12,528.03 |
| 4 | Email | 33,599 | 5.00 | 10.01% | 12,526.39 |
| 5 | YouTube | 33,392 | 4.99 | 10.00% | 12,481.89 |
| 6 | Instagram | 33,392 | 4.99 | 9.97% | 12,491.76 |

- **Strongest ROI:** Facebook (5.02), followed by Website (5.01). The gap to the lowest channels (YouTube and
  Instagram, 4.99) is only 0.03.
- **Acquisition cost vs ROI:** Facebook and Website combine above-average ROI with acquisition cost at or below
  the overall average (12,504.39 for Website; Facebook is slightly above it). Google Ads and Email have the highest
  acquisition costs (12,528.03 and 12,526.39) with ROI of about 5.00.
- **Lowest CTR:** Google Ads (9.91%); the other channels range from 9.97% to 10.02%.

### Campaign types
- All five campaign types (Display, Email, Influencer, Search, Social Media) average an ROI of about 5.0.
- CTR by campaign type ranges from 9.95% (Search and Email) to 10.02% (Social Media); each type has about
  0.22 billion impressions.

### Customer segments, audiences and locations
- Average ROI is 5.00 across customer segments and 5.01 across target audiences. Average conversion rate is about
  0.1 for every target audience (scale as defined in the source data).
- **Channel × segment ROI matrix:** the highest cell is Facebook × Tech Enthusiasts (5.05), then Google Ads ×
  Fashionistas and Website × Foodies (both 5.03). The lowest is YouTube × Fashionistas (4.95).
- Average engagement scores are about 5.5 (individual values range from about 5.43 to 5.56).
- Impressions are about 0.2 billion in each of the five cities.

### Monthly pattern
Monthly CTR stays between about 9.90% and 10.10% in 2021, and monthly clicks between about 8.5M and just above
9.0M, with no strong trend.

### Interpretation
Every group's ROI falls within about 4.95 to 5.05 and CTR within about 9.9% to 10.1%. These differences are very
small, and the near-identical values suggest the dataset is synthetic or evenly generated. The data **does not show
that any channel, campaign type or segment is clearly stronger**, so small gaps should not be used alone to justify
budget changes.

## Business Recommendations

- **Do not reallocate budget based on these small differences.** They are too narrow to be reliable.
- **Review individual campaigns** with high acquisition cost and below-average ROI (use the SQL flags) instead of
  relying on channel averages.
- **Run controlled tests** (for example A/B tests) on Facebook and Website, which are marginally ahead, before
  changing spend.
- **Test creative and targeting on Google Ads**, which has the lowest CTR and the highest average acquisition cost.
- **Collect verified revenue, ad spend and new-customer data** so ROAS and CAC can be calculated.

## KPI Definitions

- **CTR:** Clicks / Impressions × 100
- **Average ROI:** average of the dataset's ROI column (displayed as 5.00; the scale and definition require
  verification)
- **Conversion Rate:** dataset-provided metric; definition requires verification
- **Acquisition Cost:** dataset-provided cost field; meaning requires verification
- **ROAS:** not calculated; verified revenue and ad spend are unavailable
- **CAC:** not calculated; new-customer counts and acquisition spend are unavailable

## Attribution Assumptions

- ROI in the source data is treated as **attributed** to each campaign, not proven to be caused by it.
- The attribution method used by the source is not stated.
- Returns, cancellations, view-through conversions and organic sales are not identified in the data.

## Limitations

- The dataset has no transaction-level revenue, so ROAS and CAC cannot be calculated.
- ROI, conversion rate and acquisition cost definitions are not verified.
- Group averages hide campaign-level variation and treat small and large campaigns equally.
- Metrics are very uniform across groups, so differences are too small to support strong conclusions.
- Only 2021 is covered. Observed patterns do not establish causation.

## Project Structure

```text
Marketing-Campaign-ROI-Analysis/
│
├── data/
│   ├── raw/
│   ├── cleaned/
│   └── marketing_campaign.db
│
├── notebooks/
│   ├── 01_data_cleaning.ipynb
│   ├── 02_marketing_eda.ipynb
│   └── 03_sql_database_setup.ipynb
│
├── sql/
│   ├── schema.sql
│   └── marketing_analysis.sql
│
├── powerbi/
│   └── campaign_analysis.pbix
│
├── reports/
│   ├── business_insights.md
│   └── (chart images and summary CSVs)
│
├── screenshots/
│   ├── dashboard_1_executive_overview.png
│   ├── dashboard_2_campaign_performance.png
│   └── dashboard_3_customer_segmentation.png
│
├── requirements.txt
├── .gitignore
└── README.md
```

## How to Explore This Project

1. Look at the dashboard screenshots for a quick overview.
2. Read `reports/business_insights.md` for findings and recommendations.
3. Review the notebooks for data cleaning and exploratory analysis.
4. Explore the SQL scripts for business queries.
5. Open `powerbi/campaign_analysis.pbix` in Power BI Desktop to interact with the dashboards.

## Author
Aman Mathew

## Note
This project is for learning and portfolio demonstration only. 