SELECT
  member_casual,
  hour_of_day,
  COUNT(*) AS total_rides,
  ROUND(AVG(ride_length_seconds) / 60, 1) AS avg_ride_length_minutes
FROM `cyclistic_trips.cleaned_trips`
GROUP BY hour_of_day, member_casual
ORDER BY hour_of_day ASC;