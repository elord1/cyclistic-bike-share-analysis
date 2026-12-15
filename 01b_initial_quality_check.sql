SELECT
  COUNT(*) AS total_rows,
  COUNTIF(TIMESTAMP_DIFF(ended_at, started_at, SECOND) <= 0) AS negative_or_zero_duration,
  COUNTIF(TIMESTAMP_DIFF(ended_at, started_at, SECOND) > 86400) AS rides_over_24_hours,
  COUNTIF(start_station_name IS NULL OR start_station_name = '') AS missing_start_station,
  COUNTIF(end_station_name IS NULL OR end_station_name = '') AS missing_end_station
FROM `cyclistic_trips.combined_trips`;
