# Nykaa Campaign Analytics — Power BI Dashboard Guide

---

## Step 1: Load the Data

1. Open **Power BI Desktop**
2. Click **Home → Get Data → Text/CSV**
3. Select `clean_nykaa_campaign_data.csv`
4. In the preview dialog click **Transform Data** to open Power Query

---

## Step 2: Power Query Transformations

Apply these transformations in **Power Query Editor**:

### 2a. Set Correct Data Types
| Column | Type |
|---|---|
| Campaign_ID | Text |
| Campaign_Type, Target_Audience, Channel_Used, Language, Customer_Segment | Text |
| Duration, Impressions, Clicks, Leads, Conversions, Revenue, Year, Month | Whole Number |
| Acquisition_Cost, ROI, Engagement_Score, CTR, Conversion_Rate | Decimal Number |
| Date | Date |

### 2b. Add a Date Column (if not already parsed)
- Select the **Date** column → **Transform → Data Type → Date**

### 2c. Create a Primary Channel Column
- **Add Column → Custom Column**, name it `Primary_Channel`:
```
Text.BeforeDelimiter([Channel_Used], ",")
```
This extracts the first channel from multi-value Channel_Used strings.

### 2d. Create Duration Bucket Column
- **Add Column → Custom Column**, name it `Duration_Bucket`:
```
if [Duration] <= 10 then "Short (5-10 days)"
else if [Duration] <= 20 then "Medium (11-20 days)"
else "Long (21-30 days)"
```

Click **Close & Apply**.

---

## Step 3: Create a Date Table (for Time Intelligence)

In the **Modeling** tab, click **New Table**:
```dax
Date_Table = CALENDARAUTO()
```

Then add columns:
```dax
Year   = YEAR(Date_Table[Date])
Month  = MONTH(Date_Table[Date])
MonthName = FORMAT(Date_Table[Date], "MMM")
Quarter = "Q" & QUARTER(Date_Table[Date])
```

**Create relationship**: `Date_Table[Date]` → `nykaa_campaigns[Date]` (Many-to-One)

---

## Step 4: Key DAX Measures

Create these measures in a dedicated **_Measures** table:

```dax
-- Basic Aggregates
Total Revenue      = SUM(nykaa_campaigns[Revenue])
Total Impressions  = SUM(nykaa_campaigns[Impressions])
Total Clicks       = SUM(nykaa_campaigns[Clicks])
Total Leads        = SUM(nykaa_campaigns[Leads])
Total Conversions  = SUM(nykaa_campaigns[Conversions])
Total Campaigns    = DISTINCTCOUNT(nykaa_campaigns[Campaign_ID])

-- Averages
Avg ROI            = AVERAGE(nykaa_campaigns[ROI])
Avg CTR %          = AVERAGE(nykaa_campaigns[CTR]) * 100
Avg Conv Rate %    = AVERAGE(nykaa_campaigns[Conversion_Rate]) * 100
Avg Engagement     = AVERAGE(nykaa_campaigns[Engagement_Score])
Avg Acq Cost       = AVERAGE(nykaa_campaigns[Acquisition_Cost])

-- Funnel Rates
Overall CTR        = DIVIDE(SUM(nykaa_campaigns[Clicks]), SUM(nykaa_campaigns[Impressions]))
Lead Rate          = DIVIDE(SUM(nykaa_campaigns[Leads]), SUM(nykaa_campaigns[Clicks]))
Conv Rate          = DIVIDE(SUM(nykaa_campaigns[Conversions]), SUM(nykaa_campaigns[Leads]))

-- Revenue Efficiency
Revenue per Cost   = DIVIDE([Total Revenue], SUM(nykaa_campaigns[Acquisition_Cost]))

-- YoY Revenue Change
Revenue PY         = CALCULATE([Total Revenue], SAMEPERIODLASTYEAR(Date_Table[Date]))
Revenue YoY %      = DIVIDE([Total Revenue] - [Revenue PY], [Revenue PY])
```

---

## Step 5: Dashboard Pages & Visuals

### PAGE 1 — Executive Summary

| Visual | Type | Fields |
|---|---|---|
| Total Revenue | Card | `Total Revenue` |
| Avg ROI | Card | `Avg ROI` |
| Avg CTR | Card | `Avg CTR %` |
| Total Campaigns | Card | `Total Campaigns` |
| Revenue by Campaign Type | Donut/Pie Chart | Legend: `Campaign_Type`, Values: `Total Revenue` |
| Monthly Revenue Trend | Line Chart | X: `Date` (Month level), Y: `Total Revenue` |
| Top Channels by ROI | Bar Chart | Y: `Primary_Channel`, X: `Avg ROI` |

> **Tip**: Add a **Date Slicer** (Year, Month) and a **Campaign Type Slicer** at the top.

---

### PAGE 2 — Campaign Performance Deep Dive

| Visual | Type | Fields |
|---|---|---|
| CTR by Campaign Type | Clustered Bar | Y: `Campaign_Type`, X: `Avg CTR %` |
| Conversion Rate by Audience | Bar Chart | Y: `Target_Audience`, X: `Avg Conv Rate %` |
| ROI vs Revenue Scatter | Scatter Chart | X: `Avg ROI`, Y: `Total Revenue`, Details: `Campaign_Type` |
| Revenue by Duration Bucket | Bar Chart | Y: `Duration_Bucket`, X: `Total Revenue` |
| Campaign Type × Audience Matrix | Matrix | Rows: `Campaign_Type`, Cols: `Target_Audience`, Values: `Avg ROI` |

---

### PAGE 3 — Audience & Language Insights

| Visual | Type | Fields |
|---|---|---|
| Revenue by Target Audience | Funnel Chart | Group: `Target_Audience`, Values: `Total Revenue` |
| Engagement Score by Language | Column Chart | X: `Language`, Y: `Avg Engagement` |
| Revenue by Language | Donut Chart | Legend: `Language`, Values: `Total Revenue` |
| Customer Segment KPIs | Table | `Customer_Segment`, `Total Revenue`, `Avg ROI`, `Total Conversions`, `Avg Acq Cost` |
| Audience vs Language Heatmap | Matrix | Rows: `Target_Audience`, Cols: `Language`, Values: `Total Revenue` |

---

### PAGE 4 — Funnel & Acquisition Analysis

| Visual | Type | Fields |
|---|---|---|
| Impression→Click→Lead→Conv Funnel | Funnel Chart | Use four measures stacked |
| Acquisition Cost by Type | Bar Chart | Y: `Campaign_Type`, X: `Avg Acq Cost` |
| Revenue per Cost by Type | Bar Chart | Y: `Campaign_Type`, X: `Revenue per Cost` |
| Clicks vs Conversions by Month | Line & Clustered Column | X: Month, Column: `Total Clicks`, Line: `Total Conversions` |

**Funnel visual values** (create 4 separate measures):
```dax
Funnel Impressions = SUM(nykaa_campaigns[Impressions])
Funnel Clicks      = SUM(nykaa_campaigns[Clicks])
Funnel Leads       = SUM(nykaa_campaigns[Leads])
Funnel Conversions = SUM(nykaa_campaigns[Conversions])
```

---

### PAGE 5 — Time Intelligence & Trends

| Visual | Type | Fields |
|---|---|---|
| YoY Revenue Comparison | Clustered Column | X: `Month`, Y: `Total Revenue` + `Revenue PY`, Legend: Year |
| YoY % Change | Line Chart | X: Month, Y: `Revenue YoY %` |
| Revenue Heatmap by Month & Campaign Type | Matrix | Rows: `Month`, Cols: `Campaign_Type`, Values: `Total Revenue` |
| Engagement Trend by Month | Area Chart | X: Month, Y: `Avg Engagement` |

---

## Step 6: Slicers & Interactivity

Add these **Slicers** to every page (sync them via **View → Sync Slicers**):

- **Year** — Tile or Dropdown slicer
- **Campaign_Type** — Multi-select list
- **Channel_Used / Primary_Channel** — Dropdown
- **Target_Audience** — Multi-select list
- **Language** — Dropdown
- **Duration_Bucket** — Tile slicer

---

## Step 7: Formatting Tips

- **Theme**: Use a consistent brand color palette (Nykaa's pink: `#FC2779`, grey: `#4A4A4A`, light: `#F9F9F9`)
- **Card KPIs**: Bold font size 28–36, no borders, soft background
- **Charts**: Disable gridlines for cleaner look; use data labels sparingly
- **Title each page** in the header with a clear page name
- **Tooltips**: Enable rich tooltips on scatter and line charts

---

## Key Insights to Highlight in the Report

1. **Influencer campaigns** generate the highest average revenue (₹5.18L avg), closely followed by Paid Ads and Social Media.
2. **Email as the primary channel** delivers the best average ROI (~2.78), outperforming all other channels.
3. **Premium Shoppers and College Students** are the highest-revenue audience segments.
4. **Hindi-language campaigns** show the highest average revenue and ROI among all languages.
5. **Medium-duration campaigns (11–20 days)** achieve the best ROI vs. cost balance.
6. Revenue peaked in **July 2024** and shows a declining trend into mid-2025.
7. The conversion funnel is healthy: average conversion rate is ~55%, meaning more than half of leads convert.
