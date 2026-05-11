# 🅿️ Parking Data Analysis & Optimization System

![Python](https://img.shields.io/badge/Python-3.8%2B-blue?logo=python)
![Pandas](https://img.shields.io/badge/Pandas-Data%20Cleaning-green?logo=pandas)
![SQL](https://img.shields.io/badge/SQL-Analysis%20Queries-orange?logo=mysql)
![Excel](https://img.shields.io/badge/Excel-Dashboard-brightgreen?logo=microsoft-excel)
![Status](https://img.shields.io/badge/Status-Complete-success)

---

## 📌 Project Overview

A complete end-to-end **Data Analysis project** that simulates real-world parking lot management. This project covers the full data analytics lifecycle: raw data ingestion, cleaning, SQL-based analysis, and Excel dashboard visualization — making it ideal for **Data Analyst Intern portfolios**.

---

## 🧩 Problem Statement

Urban parking lots face two major problems:

1. **Underutilization** — Many slots remain empty during off-peak hours, causing revenue loss
2. **Overcrowding** — High-demand locations and time slots hit 100% occupancy, causing customer dissatisfaction

**Goal**: Analyze historical parking data to identify usage patterns, revenue opportunities, and areas needing optimization.

---

## 🗂️ Project Structure

```
parking-data-analysis/
│
├── data/
│   ├── parking_data.csv            ← Raw dataset (200+ rows, with noise)
│   └── parking_data_cleaned.csv    ← Output after running cleaning script
│
├── scripts/
│   └── data_cleaning.py            ← Python script (pandas-only)
│
├── sql/
│   └── analysis_queries.sql        ← 12 business intelligence queries
│
├── excel/
│   └── dashboard_guide.md          ← Step-by-step Excel dashboard guide
│
└── README.md                       ← You are here
```

---

## 🛠️ Tools & Technologies

| Tool | Purpose |
|------|---------|
| **Python 3.8+** | Data cleaning & transformation |
| **Pandas** | DataFrame operations, imputation, export |
| **SQL (MySQL/PostgreSQL/SQLite)** | Business queries, aggregations, trends |
| **Microsoft Excel** | Pivot Tables, VLOOKUP, charts, dashboard |
| **GitHub** | Version control & project showcase |

---

## 📊 Dataset Description

**File**: `data/parking_data.csv`

| Column | Type | Description |
|--------|------|-------------|
| `parking_id` | String | Unique record identifier (P001–P223) |
| `location` | String | Parking area name (10 Pune locations) |
| `date` | Date | Date of observation (Jan 2024) |
| `time_slot` | Categorical | Morning / Afternoon / Evening / Night |
| `total_slots` | Integer | Total available parking slots |
| `occupied_slots` | Integer | Number of occupied slots |
| `price_per_hour` | Float | Hourly parking rate (₹) |
| `revenue` | Float | Revenue generated (₹) |

**Intentional Data Quality Issues** (for cleaning practice):
- Missing values in `occupied_slots` and `revenue`
- `occupied_slots > total_slots` (impossible values)
- Negative `occupied_slots` (invalid entries)
- Duplicate rows

---

## 🚀 How to Run This Project

### Step 1: Clone the Repository
```bash
git clone https://github.com/yourusername/parking-data-analysis.git
cd parking-data-analysis
```

### Step 2: Install Dependencies
```bash
pip install pandas
```

### Step 3: Run the Data Cleaning Script
```bash
cd scripts
python data_cleaning.py
```

This generates `data/parking_data_cleaned.csv`

### Step 4: Run SQL Queries
- Import `parking_data_cleaned.csv` into MySQL Workbench, DBeaver, or SQLite
- Run queries from `sql/analysis_queries.sql` one by one
- Explore results and note patterns

### Step 5: Build the Excel Dashboard
- Open `data/parking_data_cleaned.csv` in Excel
- Follow the step-by-step guide in `excel/dashboard_guide.md`

---

## 🔍 Key Business Insights

> Insights derived from the January 2024 dataset across 10 Pune parking locations.

### 💡 Insight 1 — Evening is the Most Profitable Time Slot
Evening sessions consistently show the **highest occupancy rates (85–99%)** and highest prices (₹35–₹40/hr), making them the strongest revenue contributors. Morning ranks second.

### 💡 Insight 2 — Magarpatta & Viman Nagar Are Top Earners
These commercial hubs generate **30% more revenue** than residential areas like Kothrud and Wakad, likely due to office complexes and IT parks driving sustained demand.

### 💡 Insight 3 — Night Slots Are Severely Underutilized
Night time slots average only **20–30% occupancy** across all locations. At ₹10–₹20/hr, they generate minimal revenue — a strong candidate for **dynamic pricing or monthly pass promotions**.

### 💡 Insight 4 — Wakad Shows Unusual Evening Drops
Despite high morning/afternoon demand, Wakad's Evening occupancy drops to **~42%** — significantly below the city average. This suggests a demographic shift (office workers leave by evening) and could benefit from targeted promotions.

### 💡 Insight 5 — Hinjewadi Has High Capacity but Low Evening Retention
With 150 total slots, Hinjewadi is the largest lot but sees only **40–50% evening occupancy**, while maintaining 90%+ in the afternoon. This points to an IT park dependency pattern.

### 💡 Insight 6 — Revenue Loss from Empty Slots is Significant
Across all locations and nights, an estimated **₹8,000–₹12,000/day** is lost to unoccupied slots. Targeted campaigns during off-peak hours could recover 15–25% of this.

---

## 📈 Parking Optimization Suggestions

| Problem | Suggestion |
|---------|-----------|
| Low night occupancy | Introduce monthly passes for overnight parking at discounted rates |
| Evening overcrowding at Magarpatta | Add dynamic pricing: raise rates 10–15% during peak hours |
| Wakad evening drops | Partner with nearby restaurants/malls for validation discounts |
| Hinjewadi weekend underuse | Market to residential users on weekends with flat-rate offers |
| High demand at Viman Nagar | Implement advance booking via app to guarantee a slot |
| Revenue leakage overall | SLA monitoring: auto-alert when occupancy > 90% for 2+ consecutive slots |

---

## 📋 SLA Tracking Explanation

**SLA (Service Level Agreement)** in parking context defines acceptable thresholds for occupancy and revenue performance.

**Example SLAs defined for this project:**

| Metric | Target | Alert Threshold |
|--------|--------|----------------|
| Peak hour occupancy | ≥ 80% | < 70% triggers review |
| Revenue per session | ≥ ₹2,000 | < ₹1,500 flags location |
| Data completeness | 100% | Any null = pipeline error |
| Evening utilization | ≥ 75% | < 60% = optimization needed |

The SQL Query 10 in `analysis_queries.sql` tracks locations that consistently exceed 85% occupancy — a proxy for demand SLA compliance.

---

## 📸 Screenshots

> *(Add your own screenshots after completing the Excel dashboard)*

| Screenshot | Description |
|------------|-------------|
| `screenshots/dashboard_overview.png` | Full Excel dashboard view |
| `screenshots/pivot_revenue.png` | Revenue by location pivot table |
| `screenshots/occupancy_heatmap.png` | Occupancy rate color heatmap |
| `screenshots/sql_results.png` | Sample SQL query output |

---

## 📝 Resume-Ready Project Description

> Copy-paste this into your resume or LinkedIn profile:

**Parking Data Analysis & Optimization System** *(Jan 2024)*
- Designed and executed an end-to-end data analysis project on 200+ records of urban parking data using **Python (Pandas), SQL, and Excel**
- Performed data cleaning including null imputation, duplicate removal, and anomaly correction, improving data quality by ~15%
- Wrote 12 SQL queries to analyze revenue trends, peak occupancy, and underutilized locations, surfacing ₹10K+/day in potential revenue recovery
- Built an interactive Excel dashboard with Pivot Tables, slicers, and dynamic charts for real-time location performance monitoring
- Derived 6 actionable business insights and proposed data-driven optimization strategies including dynamic pricing and SLA tracking

---

## 🤝 Contributing

This is a portfolio project, but suggestions are welcome! Feel free to:
- Open an issue for bugs or improvements
- Fork and enhance with Power BI or Tableau visualizations
- Add machine learning models for demand forecasting

---

## 📄 License

This project is open source under the [MIT License](LICENSE).

---

## 👤 Author

**[Your Name]**
- 📧 your.email@example.com
- 💼 [LinkedIn](https://linkedin.com/in/yourprofile)
- 🐱 [GitHub](https://github.com/yourusername)

---

*Built as part of a Data Analyst Intern portfolio project • January 2024*
