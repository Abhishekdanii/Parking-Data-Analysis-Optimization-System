# =============================================================
# Parking Data Analysis & Optimization System
# Script: data_cleaning.py
# Description: Cleans raw parking dataset for analysis
# =============================================================

import pandas as pd

# ─────────────────────────────────────────
# STEP 1: Load Raw Data
# ─────────────────────────────────────────

print("=" * 55)
print("  Parking Data Cleaning Script")
print("=" * 55)

df = pd.read_csv("../data/parking_data.csv")

print(f"\n[INFO] Raw dataset loaded: {df.shape[0]} rows, {df.shape[1]} columns")
print("\n[INFO] Column-wise missing values:")
print(df.isnull().sum())

# ─────────────────────────────────────────
# STEP 2: Remove Duplicate Rows
# ─────────────────────────────────────────

before_dedup = len(df)
df = df.drop_duplicates()
after_dedup = len(df)

print(f"\n[CLEAN] Duplicates removed: {before_dedup - after_dedup} rows dropped")

# ─────────────────────────────────────────
# STEP 3: Fix Incorrect Values
#         - occupied_slots > total_slots  (impossible)
#         - occupied_slots < 0            (invalid)
# ─────────────────────────────────────────

invalid_mask = (df["occupied_slots"] > df["total_slots"]) | (df["occupied_slots"] < 0)
invalid_count = invalid_mask.sum()

print(f"\n[CLEAN] Invalid occupied_slots values found: {invalid_count}")

# Cap occupied_slots at total_slots; set negatives to 0
df.loc[df["occupied_slots"] > df["total_slots"], "occupied_slots"] = df["total_slots"]
df.loc[df["occupied_slots"] < 0, "occupied_slots"] = 0

print(f"[CLEAN] Corrected {invalid_count} impossible occupancy values")

# ─────────────────────────────────────────
# STEP 4: Handle Missing Values
# ─────────────────────────────────────────

# Fill missing occupied_slots with location+time_slot median
df["occupied_slots"] = df.groupby(["location", "time_slot"])["occupied_slots"].transform(
    lambda x: x.fillna(x.median())
)

# Recalculate revenue where missing: occupied_slots * price_per_hour
df["revenue"] = df["revenue"].fillna(df["occupied_slots"] * df["price_per_hour"])

print(f"\n[CLEAN] Missing values after imputation:")
print(df.isnull().sum())

# ─────────────────────────────────────────
# STEP 5: Data Type Validation
# ─────────────────────────────────────────

df["date"] = pd.to_datetime(df["date"])
df["occupied_slots"] = df["occupied_slots"].astype(int)
df["total_slots"] = df["total_slots"].astype(int)
df["revenue"] = df["revenue"].astype(float).round(2)

print("\n[CLEAN] Data types validated and corrected")

# ─────────────────────────────────────────
# STEP 6: Add Derived Columns (for Analysis)
# ─────────────────────────────────────────

df["occupancy_rate"] = (df["occupied_slots"] / df["total_slots"] * 100).round(2)
df["day_of_week"]    = df["date"].dt.day_name()
df["week_number"]    = df["date"].dt.isocalendar().week.astype(int)
df["month"]          = df["date"].dt.month_name()

print("\n[FEATURE] Added derived columns: occupancy_rate, day_of_week, week_number, month")

# ─────────────────────────────────────────
# STEP 7: Validate time_slot Categories
# ─────────────────────────────────────────

valid_slots = {"Morning", "Afternoon", "Evening", "Night"}
invalid_slots = df[~df["time_slot"].isin(valid_slots)]

if not invalid_slots.empty:
    print(f"\n[WARN] {len(invalid_slots)} rows with unexpected time_slot values found and removed")
    df = df[df["time_slot"].isin(valid_slots)]
else:
    print("\n[OK] All time_slot values are valid")

# ─────────────────────────────────────────
# STEP 8: Final Summary
# ─────────────────────────────────────────

print("\n" + "=" * 55)
print("  Cleaning Summary")
print("=" * 55)
print(f"  Original rows  : {before_dedup}")
print(f"  Cleaned rows   : {len(df)}")
print(f"  Rows removed   : {before_dedup - len(df)}")
print(f"  Columns        : {df.shape[1]}")
print(f"  Locations      : {df['location'].nunique()}")
print(f"  Date range     : {df['date'].min().date()} to {df['date'].max().date()}")
print(f"  Total revenue  : ₹{df['revenue'].sum():,.2f}")
print(f"  Avg occupancy  : {df['occupancy_rate'].mean():.2f}%")
print("=" * 55)

# ─────────────────────────────────────────
# STEP 9: Export Cleaned Data
# ─────────────────────────────────────────

output_path = "../data/parking_data_cleaned.csv"
df.to_csv(output_path, index=False)
print(f"\n[DONE] Cleaned dataset saved to: {output_path}")
print("\nCleaned dataset preview:")
print(df.head(5).to_string(index=False))
