CREATE OR REPLACE TABLE `cyclistic_trips.cleaned_trips` AS
SELECT
  *,
  TIMESTAMP_DIFF(ended_at, started_at, SECOND) AS ride_length_seconds,
  EXTRACT(DAYOFWEEK FROM started_at) AS day_of_week,  -- 1 = Sunday
  EXTRACT(HOUR FROM started_at) AS hour_of_day,
  CASE 
    WHEN start_station_name IS NULL OR start_station_name = '' THEN 'Unknown'
    ELSE start_station_name 
  END AS start_station_name_clean,
  CASE 
    WHEN end_station_name IS NULL OR end_station_name = '' THEN 'Unknown'
    ELSE end_station_name 
  END AS end_station_name_clean
FROM `cyclistic_trips.combined_trips`
WHERE TIMESTAMP_DIFF(ended_at, started_at, SECOND) > 0
  AND TIMESTAMP_DIFF(ended_at, started_at, SECOND) <= 86400;
