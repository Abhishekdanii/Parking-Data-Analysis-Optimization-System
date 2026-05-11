-- =============================================================
-- Parking Data Analysis & Optimization System
-- File: analysis_queries.sql
-- Description: Business intelligence queries on parking data
-- Database: Compatible with MySQL / PostgreSQL / SQLite
-- =============================================================


-- =============================================================
-- TABLE SETUP (run once to create table from cleaned CSV)
-- =============================================================

CREATE TABLE IF NOT EXISTS parking_data (
    parking_id      VARCHAR(10),
    location        VARCHAR(100),
    date            DATE,
    time_slot       VARCHAR(20),
    total_slots     INT,
    occupied_slots  INT,
    price_per_hour  DECIMAL(8,2),
    revenue         DECIMAL(10,2),
    occupancy_rate  DECIMAL(5,2),
    day_of_week     VARCHAR(15),
    week_number     INT,
    month           VARCHAR(15)
);


-- =============================================================
-- QUERY 1: Total Revenue by Location
-- =============================================================

SELECT
    location,
    SUM(revenue)              AS total_revenue,
    ROUND(AVG(revenue), 2)    AS avg_daily_revenue,
    COUNT(*)                  AS total_records
FROM parking_data
GROUP BY location
ORDER BY total_revenue DESC;


-- =============================================================
-- QUERY 2: Peak Time Slots (by average occupancy & revenue)
-- =============================================================

SELECT
    time_slot,
    ROUND(AVG(occupancy_rate), 2)   AS avg_occupancy_pct,
    SUM(revenue)                    AS total_revenue,
    COUNT(*)                        AS num_records
FROM parking_data
GROUP BY time_slot
ORDER BY avg_occupancy_pct DESC;


-- =============================================================
-- QUERY 3: Occupancy Rate by Location and Time Slot
-- =============================================================

SELECT
    location,
    time_slot,
    ROUND(AVG(occupancy_rate), 2)   AS avg_occupancy_pct,
    ROUND(AVG(revenue), 2)          AS avg_revenue
FROM parking_data
GROUP BY location, time_slot
ORDER BY location, avg_occupancy_pct DESC;


-- =============================================================
-- QUERY 4: Top 5 Performing Locations (by total revenue)
-- =============================================================

SELECT
    location,
    SUM(revenue)                          AS total_revenue,
    ROUND(AVG(occupancy_rate), 2)         AS avg_occupancy_pct,
    ROUND(SUM(revenue) / COUNT(*), 2)     AS revenue_per_session
FROM parking_data
GROUP BY location
ORDER BY total_revenue DESC
LIMIT 5;


-- =============================================================
-- QUERY 5: Low Utilization Areas (occupancy < 50%)
-- =============================================================

SELECT
    location,
    time_slot,
    ROUND(AVG(occupancy_rate), 2)     AS avg_occupancy_pct,
    SUM(total_slots - occupied_slots) AS avg_empty_slots
FROM parking_data
GROUP BY location, time_slot
HAVING AVG(occupancy_rate) < 50
ORDER BY avg_occupancy_pct ASC;


-- =============================================================
-- QUERY 6: Daily Revenue Trend
-- =============================================================

SELECT
    date,
    day_of_week,
    SUM(revenue)                      AS daily_revenue,
    ROUND(AVG(occupancy_rate), 2)     AS avg_occupancy_pct,
    SUM(occupied_slots)               AS total_occupied
FROM parking_data
GROUP BY date, day_of_week
ORDER BY date ASC;


-- =============================================================
-- QUERY 7: Weekly Revenue Trend
-- =============================================================

SELECT
    week_number,
    SUM(revenue)                      AS weekly_revenue,
    ROUND(AVG(occupancy_rate), 2)     AS avg_occupancy_pct,
    COUNT(DISTINCT date)              AS days_in_week
FROM parking_data
GROUP BY week_number
ORDER BY week_number ASC;


-- =============================================================
-- QUERY 8: Revenue by Day of Week (busiest days)
-- =============================================================

SELECT
    day_of_week,
    ROUND(AVG(revenue), 2)            AS avg_revenue,
    ROUND(AVG(occupancy_rate), 2)     AS avg_occupancy_pct,
    SUM(revenue)                      AS total_revenue
FROM parking_data
GROUP BY day_of_week
ORDER BY avg_revenue DESC;


-- =============================================================
-- QUERY 9: Underperforming Slots (potential lost revenue)
-- =============================================================

SELECT
    location,
    date,
    time_slot,
    total_slots,
    occupied_slots,
    (total_slots - occupied_slots)                          AS empty_slots,
    ROUND((total_slots - occupied_slots) * price_per_hour, 2) AS lost_revenue_estimate
FROM parking_data
WHERE occupancy_rate < 60
ORDER BY lost_revenue_estimate DESC
LIMIT 20;


-- =============================================================
-- QUERY 10: SLA Tracking — Locations with Consistent
--           Occupancy > 85% (High Demand Alert)
-- =============================================================

SELECT
    location,
    COUNT(*) AS high_demand_sessions,
    ROUND(AVG(occupancy_rate), 2) AS avg_occupancy_pct
FROM parking_data
WHERE occupancy_rate >= 85
GROUP BY location
HAVING COUNT(*) >= 3
ORDER BY high_demand_sessions DESC;


-- =============================================================
-- QUERY 11: Price vs Occupancy Correlation Summary
-- =============================================================

SELECT
    price_per_hour,
    COUNT(*)                          AS num_sessions,
    ROUND(AVG(occupancy_rate), 2)     AS avg_occupancy_pct,
    ROUND(AVG(revenue), 2)            AS avg_revenue
FROM parking_data
GROUP BY price_per_hour
ORDER BY price_per_hour ASC;


-- =============================================================
-- QUERY 12: Monthly Summary
-- =============================================================

SELECT
    month,
    SUM(revenue)                       AS monthly_revenue,
    ROUND(AVG(occupancy_rate), 2)      AS avg_occupancy_pct,
    SUM(occupied_slots)                AS total_parked_vehicles,
    COUNT(DISTINCT location)           AS active_locations
FROM parking_data
GROUP BY month
ORDER BY monthly_revenue DESC;
