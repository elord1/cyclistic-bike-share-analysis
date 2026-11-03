SELECT
  member_casual,
  ROUND(AVG(ride_length_seconds) / 60, 1) AS avg_ride_length_minutes,
  COUNT(*) AS total_rides
FROM `cyclistic_trips.cleaned_trips`
GROUP BY member_casual;