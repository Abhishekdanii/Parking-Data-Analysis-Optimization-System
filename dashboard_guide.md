# 📊 Excel Dashboard Guide
## Parking Data Analysis & Optimization System

---

## Prerequisites

- Open `parking_data_cleaned.csv` in Microsoft Excel (2016 or later)
- Save it as `.xlsx` before making any changes
- Enable the **Data Analysis ToolPak** if needed: `File → Options → Add-ins → Analysis ToolPak`

---

## PART 1 — Setting Up Your Data

### Step 1: Format as a Table
1. Click any cell in your data
2. Press `Ctrl + T` → Check "My table has headers" → Click OK
3. Name the table `ParkingData` in the Table Design tab

This enables dynamic ranges for all formulas and Pivot Tables.

---

## PART 2 — Pivot Tables

### Pivot Table 1: Revenue by Location
**Purpose**: See which parking areas generate the most money

| Steps |
|-------|
| 1. Click inside the table |
| 2. Go to `Insert → PivotTable` → Place in a **New Sheet** |
| 3. Name the sheet `PT_Revenue` |
| 4. Drag **location** → Rows |
| 5. Drag **revenue** → Values (set to Sum) |
| 6. Drag **time_slot** → Columns |
| 7. Sort by revenue descending (right-click → Sort → Largest to Smallest) |

**Expected Output**: A matrix showing revenue for each location × time slot combination.

---

### Pivot Table 2: Occupancy Rate by Time Slot
**Purpose**: Identify the busiest times of day

| Steps |
|-------|
| 1. Insert another PivotTable on sheet `PT_Occupancy` |
| 2. Drag **time_slot** → Rows |
| 3. Drag **occupancy_rate** → Values (set to **Average**) |
| 4. Drag **day_of_week** → Columns |
| 5. Format values as Percentage: Right-click values → Number Format → Percentage (2 decimal places) |

---

### Pivot Table 3: Daily Revenue Trend
**Purpose**: Spot daily and weekly revenue patterns

| Steps |
|-------|
| 1. Insert PivotTable on sheet `PT_Daily` |
| 2. Drag **date** → Rows |
| 3. Drag **revenue** → Values (Sum) |
| 4. Right-click a date in the PivotTable → Group → select **Days** and **Weeks** |

---

## PART 3 — VLOOKUP Examples

### VLOOKUP 1: Find Revenue for a Specific Parking ID

```
=VLOOKUP("P001", ParkingData[#All], 8, FALSE)
```

- `"P001"` = the parking_id you're looking up
- `ParkingData[#All]` = full table reference
- `8` = the column number for `revenue`
- `FALSE` = exact match

**Tip**: Replace `"P001"` with a cell reference like `B2` to make it dynamic.

---

### VLOOKUP 2: Look Up Average Price for a Location

Create a summary table with unique locations in column A, then:

```
=VLOOKUP(A2, ParkingData[[location]:[price_per_hour]], 2, FALSE)
```

This pulls the first matching price for each location.

> **Pro Tip**: Use `AVERAGEIF` for better average calculations:
> ```
> =AVERAGEIF(ParkingData[location], A2, ParkingData[price_per_hour])
> ```

---

## PART 4 — Charts to Create

### Chart 1: Revenue Trend Line Chart
**Source**: Pivot Table 3 (Daily Revenue)

1. Click anywhere in `PT_Daily`
2. Go to `Insert → Charts → Line → Line with Markers`
3. Title: **"Daily Revenue Trend – January 2024"**
4. X-axis: Date | Y-axis: Revenue (₹)
5. Add a Trendline: Right-click the line → Add Trendline → Linear

**Insight to look for**: Are weekends higher or lower than weekdays?

---

### Chart 2: Occupancy Rate by Time Slot (Bar Chart)
**Source**: Pivot Table 2

1. Select the Pivot Table summary (time_slot + avg occupancy)
2. `Insert → Charts → Bar → Clustered Bar`
3. Title: **"Avg Occupancy Rate by Time Slot"**
4. Add Data Labels: Right-click bars → Add Data Labels
5. Color Morning = Blue, Afternoon = Orange, Evening = Red, Night = Grey

---

### Chart 3: Location Revenue Comparison (Horizontal Bar)
**Source**: Pivot Table 1

1. Select location + total revenue columns
2. `Insert → Charts → Bar → Horizontal Bar`
3. Sort bars from highest to lowest
4. Title: **"Total Revenue by Location"**
5. Add a reference line for average revenue:
   - Calculate average in a helper column
   - Add as a secondary series

---

### Chart 4: Occupancy Rate Heatmap (Conditional Formatting)
**Purpose**: Spot high/low patterns visually

1. From Pivot Table 2 (location × time_slot occupancy matrix)
2. Select all occupancy values
3. `Home → Conditional Formatting → Color Scales → Green–Yellow–Red`
4. Title the block: **"Occupancy Heatmap"**

---

## PART 5 — Dashboard Layout

```
┌─────────────────────────────────────────────────────┐
│  🅿️  PARKING DATA ANALYSIS DASHBOARD  |  Jan 2024   │
├──────────────┬──────────────┬───────────────────────┤
│  KPI Cards   │  KPI Cards   │      KPI Cards        │
│  Total Rev   │  Avg Occup   │   Top Location        │
├──────────────┴──────────────┴───────────────────────┤
│                                                     │
│         Chart 1: Revenue Trend (Line)               │
│                                                     │
├─────────────────────────┬───────────────────────────┤
│  Chart 2: Occupancy     │  Chart 3: Location Rev    │
│  by Time Slot (Bar)     │  Comparison (H-Bar)       │
├─────────────────────────┴───────────────────────────┤
│         Chart 4: Occupancy Heatmap                  │
│         (Conditional Formatting Matrix)             │
└─────────────────────────────────────────────────────┘
```

### KPI Card Formulas (place in cells):
| KPI | Formula |
|-----|---------|
| Total Revenue | `=SUM(ParkingData[revenue])` |
| Average Occupancy | `=AVERAGE(ParkingData[occupancy_rate])&"%"` |
| Top Location | `=INDEX(ParkingData[location],MATCH(MAX(revenue_by_loc),revenue_by_loc,0))` |
| Total Locations | `=COUNTA(UNIQUE(ParkingData[location]))` |
| Peak Time Slot | Manual based on PivotTable result |

---

## PART 6 — Slicers (Interactive Filters)

1. Click on any PivotTable
2. Go to `PivotTable Analyze → Insert Slicer`
3. Add slicers for: **location**, **time_slot**, **day_of_week**
4. Move slicers to the dashboard sheet
5. Right-click each slicer → `Report Connections` → connect to ALL pivot tables

Now clicking a slicer will update all charts simultaneously!

---

## Tips for a Professional Dashboard

- Use a consistent color palette (2–3 colors max)
- Hide gridlines: `View → uncheck Gridlines`
- Use cell borders to create "card" effects
- Freeze top rows: `View → Freeze Panes`
- Add a title row with your name and report date
- Save as `.xlsx` AND export a PDF version for sharing
