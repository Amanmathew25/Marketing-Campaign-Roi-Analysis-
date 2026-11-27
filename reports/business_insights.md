# Marketing Campaign Performance & ROI Analysis — Business Insights

*Source of values: Power BI dashboards built on `marketing_campaign_cleaned.csv` (200,000 campaign records, 2021).
Currency and the exact ROI scale are not stated in the source data and are shown as provided.*

---

## 1. Business Problem

The marketing team runs campaigns across six channels, five campaign types, five customer segments,
five target audiences and five locations. Management needs to know:

1. Which channel has the strongest ROI?
2. Which campaign type performs best?
3. Which customer segment performs best?
4. Which campaigns have high acquisition costs?
5. Which campaigns receive many impressions but relatively few clicks?
6. Which channels look more efficient on the available metrics?

**Objective:** use the campaign data to find stronger and weaker areas, and to decide what should be
investigated or tested before any budget is moved.

---

## 2. Key Findings

### Headline numbers
| Metric | Value |
|---|---|
| Total campaigns | 200,000 |
| Total impressions | ~1 billion |
| Total clicks | ~110 million |
| Overall CTR (Clicks / Impressions) | 9.98% |
| Average ROI | 5.00 |
| Average acquisition cost | 12,504.39 |

### Channel performance (all campaigns, 2021)
| Channel | Campaigns | Avg ROI | CTR | Avg Acquisition Cost |
|---|---|---|---|---|
| Facebook | 32,819 | 5.02 | 9.98% | 12,510.90 |
| Website | 33,360 | 5.01 | 10.02% | 12,487.81 |
| Google Ads | 33,438 | 5.00 | 9.91% | 12,528.03 |
| Email | 33,599 | 5.00 | 10.01% | 12,526.39 |
| YouTube | 33,392 | 4.99 | 10.00% | 12,481.89 |
| Instagram | 33,392 | 4.99 | 9.97% | 12,491.76 |
| **Overall** | **200,000** | **5.00** | **9.98%** | **12,504.39** |

### Q1. Which channel has the strongest ROI?
**Facebook** has the highest average ROI (5.02), followed by Website (5.01). YouTube and Instagram are lowest (4.99).
The gap between best and worst is only **0.03**, so the channels are effectively equal on ROI.

*Chart: `roi_by_channel.png`*

### Q2. Which campaign type performs best?
Display, Email, Influencer, Search and Social Media all show an average ROI of about **5.0** and CTR of about **10%**.
CTR by type ranges from 9.95% (Search, Email) to 10.02% (Social Media), and each type has about
0.22 billion impressions. **No campaign type stands out.**

*Chart: `roi_by_campaign_type.png`*

### Q3. Which customer segment performs best?
Average ROI is **5.00** for every segment (Foodies, Tech Enthusiasts, Health & Wellness, Fashionistas,
Outdoor Adventurers) and **5.01** across target audiences. The channel-by-segment matrix is also tight:

| Channel | Fashionistas | Foodies | Health & Wellness | Outdoor Adventurers | Tech Enthusiasts |
|---|---|---|---|---|---|
| Email | 4.99 | 4.99 | 5.02 | 4.97 | 5.01 |
| Facebook | 5.00 | 5.01 | 5.01 | 5.02 | 5.05 |
| Google Ads | 5.03 | 4.97 | 5.02 | 5.00 | 4.99 |
| Instagram | 5.01 | 5.00 | 4.97 | 4.99 | 4.97 |
| Website | 5.02 | 5.03 | 5.01 | 5.01 | 4.99 |
| YouTube | 4.95 | 5.02 | 4.99 | 5.00 | 5.01 |

Highest combination: **Facebook × Tech Enthusiasts (5.05)**, then Google Ads × Fashionistas (5.03).
Lowest: **YouTube × Fashionistas (4.95)**. The whole matrix spans about 2% around 5.00.

*Chart: `roi_by_customer_segment.png`*

### Q4. Which campaigns have high acquisition costs?
At channel level, average acquisition cost is highest for **Google Ads (12,528.03)** and **Email (12,526.39)**
and lowest for **YouTube (12,481.89)** and **Website (12,487.81)** — a spread of under 0.4%.
Individual high-cost campaigns are identified in the SQL analysis
(`sql/marketing_analysis.sql`);.

*Chart: `acquisition_cost_by_campaign.png`*

### Q5. Which campaigns get many impressions but relatively few clicks?
At channel level, **Google Ads** has the lowest CTR (9.91%), against 9.97%–10.02% for the others.
Campaign types all sit near 10% CTR with equal impressions. Campaign-level cases are flagged by the
CTR query in `sql/marketing_analysis.sql`;.

*Chart: `impressions_vs_clicks.png`*

### Q6. Which channels look more efficient on the available metrics?
| Channel | ROI | CTR | Acquisition cost | Reading |
|---|---|---|---|---|
| Website | 5.01 (2nd) | 10.02% (highest) | 12,487.81 (2nd lowest) | Marginally ahead on all three |
| Facebook | 5.02 (highest) | 9.98% | 12,510.90 | Highest ROI, mid-range cost |
| YouTube | 4.99 (lowest) | 10.00% | 12,481.89 (lowest) | Cheapest but lowest ROI |
| Instagram | 4.99 (lowest) | 9.97% | 12,491.76 | Slightly behind on ROI and CTR |
| Email | 5.00 | 10.01% | 12,526.39 | Average ROI, higher cost |
| Google Ads | 5.00 | 9.91% (lowest) | 12,528.03 (highest) | Marginally behind on CTR and cost |

On these metrics **Website and Facebook sit marginally ahead and Google Ads marginally behind**,
but the differences are small enough that they should be treated as a starting point for testing, not a conclusion.

*Charts: `roi_by_channel.png`, `ctr_by_channel.png`*

### Other observations
- **Monthly trend:** monthly CTR stays between about 9.90% and 10.10% through 2021, and monthly clicks between
  about 8.5M and just above 9.0M, with no strong upward or downward trend. *(Chart: `monthly_campaign_trends.png`)*
- **Location:** impressions are about 0.2 billion in each of New York, Miami, Chicago, Los Angeles and Houston.
- **Engagement:** average engagement score is about 5.5 across segments (individual values from about 5.43 to 5.56).

### Overall interpretation
Every group falls within about **4.95 to 5.05 ROI** and **9.9% to 10.1% CTR**. The near-identical values suggest the
dataset is synthetic or evenly generated. The data **does not show that any channel, campaign type or segment is
clearly better** than the others.

---

## 3. Recommendations

1. **Do not reallocate budget on these differences alone.** The gaps (for example Facebook 5.02 vs Instagram 4.99)
   are too small to be reliable.
2. **Review individual high-cost, low-ROI campaigns** using the SQL flags, rather than comparing channel averages.
3. **Run controlled tests** (A/B or holdout) on Website and Facebook, which are marginally ahead, before shifting spend.
4. **Test creative and targeting on Google Ads**, which has the lowest CTR and highest average acquisition cost.
5. **Collect verified revenue, ad spend and new-customer counts** so ROAS and CAC can be calculated.

---

## 4. Limitations

- ROAS and CAC could not be calculated: verified revenue, advertising spend and new-customer counts are unavailable.
- ROI, conversion rate and acquisition cost are dataset-provided fields; their definitions and scales are not verified.
- Group averages treat small and large campaigns equally and hide campaign-level variation.
- Results are uniform across groups, which limits how much can be concluded.
- Only 2021 is covered, so long-term patterns cannot be assessed.
- Patterns do not establish causation.

---

## 5. Attribution Assumptions

- ROI in the source data is treated as **attributed** to each campaign, not proven to be caused by it.
  Some customers might have purchased without the campaign.
- The source does not state its attribution method (for example last-click), so credit between channels cannot be checked.
- Returns, cancellations, view-through conversions and organic sales are not identified in the data.
- CTR = Clicks / Impressions. ROI, conversion rate and acquisition cost follow the source definitions.
- Findings are **directional** and should be validated with controlled tests and real financial data before any budget change.