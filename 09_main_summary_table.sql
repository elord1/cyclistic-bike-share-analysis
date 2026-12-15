CREATE OR REPLACE TABLE `cyclistic_trips.summary_for_dashboard` AS
SELECT
  member_casual,
  day_of_week,
  hour_of_day,
  COUNT(*) AS total_rides,
  ROUND(AVG(ride_length_seconds) / 60, 1) AS avg_ride_length_minutes
FROM `cyclistic_trips.cleaned_trips`
GROUP BY member_casual, day_of_week, hour_of_day
ORDER BY member_casual, day_of_week, hour_of_day;
