SELECT
  day_of_week,
  member_casual,
  COUNT(*) AS total_rides,
  ROUND(AVG(ride_length_seconds) / 60, 1) AS avg_ride_length_minutes
FROM `cyclistic_trips.cleaned_trips`
GROUP BY day_of_week, member_casual
ORDER BY day_of_week, member_casual;