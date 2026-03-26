# 📊 Nykaa Campaign Data Analysis & BI Dashboard

> A comprehensive 5-page Power BI dashboard analyzing 55,000 campaign records for Nykaa (2024–2025), covering revenue performance, channel effectiveness, customer segmentation, and ROI intelligence.

---

## 🖼️ Dashboard Preview

| Page | Preview |
|------|--------|
| Business Performance | ![Business Performance](screenshots/page1.png) |
| Operational Insights | ![Operational Insights](screenshots/page2.png) |
| Campaign Effectiveness | ![Campaign Effectiveness](screenshots/page3.png) |
| ROI Intelligence | ![ROI Intelligence](screenshots/page4.png) |
| Business Insights | ![Business Insights](screenshots/page5.png) |

---

## 📌 Project Overview

This project analyzes Nykaa's multi-channel marketing campaigns to uncover revenue drivers, optimize channel spend, and identify top-performing segments and campaigns.

**Dataset:** 55,000 records | **Period:** 2024–2025 | **Tool:** Power BI

---

## 🔢 Key Metrics

| Metric | Value |
|--------|-------|
| Total Revenue | ₹29 Billion |
| Total Conversions | 57 Million |
| Revenue per ₹ Spent | 2.71 |
| Avg CTR | 8.51 |
| Revenue Growth (MoM) | +12% |
| Best Campaign ROI | 74.42 (NY-CMP-13007) |
| Top Customer Segment | Working Women (₹5.8Bn) |
| Peak Revenue Month | July |

---

## 📋 Dashboard Pages

### 1. 🏢 Business Performance Dashboard
- KPI cards: Total Revenue, Conversions, Revenue per ₹ Spent, CTR
- Campaign Revenue bar chart (sorted descending by type)
- Channel Used — Top 5% revenue donut chart
- Monthly Revenue Trend line chart (Jan–Dec)
- Revenue statistics gauge (Min, Max, Avg)

### 2. 🔍 Operational Insights
- Conversion matrix: Channel × Customer Segment (heatmap-style)
- Total Revenue by Customer Segment horizontal bar chart
- Monthly Revenue Trend

### 3. 🎯 Campaign Effectiveness
- CTR vs Conversion Rate bubble chart (bubble size = Revenue)
- Campaign Efficiency Metrics table: Avg CTR, Conversion Rate, Avg ROI by type
- Average Clicks by Campaign Type bar chart
- AI Insight callout: *"Influencer campaigns generate the highest revenue contribution"*

### 4. 💰 ROI Intelligence
- Top 10 Campaign Details table (Campaign ID, Type, Revenue, ROI)
- Top 10 Campaigns by ROI horizontal bar chart

### 5. 💡 Business Insights
- Best Channel, Peak Month, Best Segment summary cards
- Top 10 Campaign Details table with revenue sparkbars

---

## 🛠️ Tools & Techniques

- **Power BI Desktop** — Report design & publishing
- **DAX** — KPI measures, MoM growth, revenue ratios
- **Data Modeling** — Relationships across campaign, channel, segment tables
- **Slicers** — Campaign Type, Month, Customer Segment, Channel Used, Year
- **Drill-throughs & Tooltips** — Interactive cross-page navigation

---

## 💡 Key Insights

1. **Influencer campaigns** lead in revenue contribution, driven by high audience trust and engagement.
2. **Paid Ads** deliver the highest individual campaign ROI (NY-CMP-13007 at 74.42).
3. **Email** is the highest-volume channel, making it essential for reach.
4. **Working Women** is the most valuable customer segment at ₹5.8Bn.
5. **July** is the peak revenue month — ideal for concentrated campaign spend.
6. Revenue per ₹ spent (2.71) is consistent across campaign types, showing balanced efficiency.

---

## 📁 Repository Structure

```
nykaa-bi-dashboard/
├── Nykaa_Campaign_Dashboard.pbix   # Power BI file
├── dataset/
│   └── nykaa_campaigns_55k.csv     # Source dataset
├── screenshots/
│   ├── page1.png
│   ├── page2.png
│   ├── page3.png
│   ├── page4.png
│   └── page5.png
└── README.md
```

---

## 🚀 Getting Started

1. Clone this repository
   ```bash
   git clone https://github.com/yourusername/nykaa-bi-dashboard.git
   ```
2. Open `Nykaa_Campaign_Dashboard.pbix` in **Power BI Desktop**
3. If needed, update the data source path to point to `dataset/nykaa_campaigns_55k.csv`
4. Refresh the dataset and explore!

---

## 📬 Connect with Me

- 💼 [LinkedIn](www.linkedin.com/in/praveen-kannan-6862382a2)
- 📧 praveenkicha01@gmail.com
- portfolio : https://agent-69bff09e215bccdb68a--stellular-lily-009aa1.netlify.app

---

⭐ *If you found this project useful, give it a star!*
