WITH labeled_rides AS (
  SELECT
    member_casual,
    CASE
      WHEN day_of_week IN (1, 7) THEN 'weekend'
      ELSE 'weekday'
    END AS day_type
  FROM `cyclistic_trips.cleaned_trips`
)
SELECT
  member_casual,
  COUNTIF(day_type = 'weekend') AS weekend_rides,
  COUNTIF(day_type = 'weekday') AS weekday_rides,
  ROUND(COUNTIF(day_type = 'weekend') * 100.0 / COUNT(*), 2) AS weekend_pct,
  ROUND(COUNTIF(day_type = 'weekday') * 100.0 / COUNT(*), 2) AS weekday_pct
FROM labeled_rides
GROUP BY member_casual
ORDER BY member_casual;