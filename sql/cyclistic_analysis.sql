-- ============================================================================
-- Cyclistic Bike-Share Analysis: Casual vs. Member Riders
-- Tool: Google BigQuery (Standard SQL)
-- Dataset: combined_tripdata_full_year -> cleaned_tripdata_full_year
-- ============================================================================


-- ----------------------------------------------------------------------------
-- 1. INITIAL DATA EXPLORATION
-- ----------------------------------------------------------------------------

-- Preview the first 10 rows of the combined dataset
SELECT *
FROM `skilled-axis-503212-s7.cyclistic_dataset.combined_tripdata_full_year`
LIMIT 10;

-- Check total row count, unique ride IDs (duplicates), and rides under 60 seconds
SELECT
  COUNT(*) AS total_rows,
  COUNT(DISTINCT ride_id) AS unique_rides,
  COUNTIF(TIMESTAMP_DIFF(ended_at, started_at, SECOND) < 60) AS rides_under_60_sec
FROM `skilled-axis-503212-s7.cyclistic_dataset.combined_tripdata_full_year`;


-- ----------------------------------------------------------------------------
-- 2. DATA CLEANING & TRANSFORMATION
-- ----------------------------------------------------------------------------

-- Create a cleaned table removing duplicate ride_ids and rides under 60 seconds,
-- and adding calculated fields for ride length (minutes), day of week, and month.
CREATE OR REPLACE TABLE `skilled-axis-503212-s7.cyclistic_dataset.cleaned_tripdata_full_year` AS
WITH deduplicated_trips AS (
  SELECT
    *,
    ROW_NUMBER() OVER (PARTITION BY ride_id ORDER BY started_at) AS row_num
  FROM `skilled-axis-503212-s7.cyclistic_dataset.combined_tripdata_full_year`
)
SELECT
  ride_id,
  rideable_type,
  started_at,
  ended_at,
  TIMESTAMP_DIFF(ended_at, started_at, MINUTE) AS ride_length_minutes,
  FORMAT_TIMESTAMP('%A', started_at) AS day_of_week,
  FORMAT_TIMESTAMP('%B', started_at) AS month,
  start_station_name,
  start_station_id,
  end_station_name,
  end_station_id,
  start_lat,
  start_lng,
  end_lat,
  end_lng,
  member_casual
FROM deduplicated_trips
WHERE row_num = 1
  AND TIMESTAMP_DIFF(ended_at, started_at, SECOND) >= 60;


-- ----------------------------------------------------------------------------
-- 3. EXPLORATORY ANALYSIS (CASUAL VS. ANNUAL MEMBERS)
-- ----------------------------------------------------------------------------

-- 3.1 Overall summary: total trips, average ride duration, and max ride duration
SELECT
  member_casual,
  COUNT(*) AS total_number_of_trips,
  ROUND(AVG(ride_length_minutes), 2) AS avg_ride_time,
  MAX(ride_length_minutes) AS max_ride_time
FROM `skilled-axis-503212-s7.cyclistic_dataset.cleaned_tripdata_full_year`
GROUP BY member_casual;

-- 3.2 Rides and average duration by day of week
SELECT
  member_casual,
  day_of_week,
  EXTRACT(DAYOFWEEK FROM started_at) AS day_num,
  COUNT(*) AS total_number_of_trips,
  ROUND(AVG(ride_length_minutes), 2) AS avg_ride_time
FROM `skilled-axis-503212-s7.cyclistic_dataset.cleaned_tripdata_full_year`
GROUP BY member_casual, day_of_week, day_num
ORDER BY member_casual, day_num ASC;

-- 3.3 Rides and average duration by month
SELECT
  member_casual,
  month,
  EXTRACT(MONTH FROM started_at) AS month_num,
  COUNT(*) AS total_number_of_rides,
  ROUND(AVG(ride_length_minutes), 2) AS avg_ride_time
FROM `skilled-axis-503212-s7.cyclistic_dataset.cleaned_tripdata_full_year`
GROUP BY member_casual, month, month_num
ORDER BY member_casual, month_num ASC;

-- 3.4 Rides and average duration by bike type (classic vs. electric)
SELECT
  member_casual,
  rideable_type,
  COUNT(*) AS total_number_of_rides,
  ROUND(AVG(ride_length_minutes), 2) AS avg_ride_time
FROM `skilled-axis-503212-s7.cyclistic_dataset.cleaned_tripdata_full_year`
GROUP BY member_casual, rideable_type
ORDER BY member_casual, total_number_of_rides DESC;

-- 3.5 Rides and average duration by hour of day
SELECT
  member_casual,
  EXTRACT(HOUR FROM started_at) AS ride_hour,
  COUNT(*) AS total_number_of_rides,
  ROUND(AVG(ride_length_minutes), 2) AS avg_ride_time
FROM `skilled-axis-503212-s7.cyclistic_dataset.cleaned_tripdata_full_year`
GROUP BY member_casual, ride_hour
ORDER BY member_casual, ride_hour ASC;

-- 3.6 Top 10 starting stations for casual riders
SELECT
  member_casual,
  start_station_name,
  COUNT(*) AS total_number_of_rides
FROM `skilled-axis-503212-s7.cyclistic_dataset.cleaned_tripdata_full_year`
WHERE member_casual = 'casual'
  AND start_station_name IS NOT NULL
GROUP BY member_casual, start_station_name
ORDER BY total_number_of_rides DESC
LIMIT 10;

-- 3.7 Top 10 starting stations for annual members
SELECT
  member_casual,
  start_station_name,
  COUNT(*) AS total_number_of_rides
FROM `skilled-axis-503212-s7.cyclistic_dataset.cleaned_tripdata_full_year`
WHERE member_casual = 'member'
  AND start_station_name IS NOT NULL
GROUP BY member_casual, start_station_name
ORDER BY total_number_of_rides DESC
LIMIT 10;
