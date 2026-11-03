WITH start_station_data AS (
  SELECT
    start_station_name_clean,
    member_casual,
    COUNT(*) AS total_rides
  FROM `cyclistic_trips.cleaned_trips`
  GROUP BY start_station_name_clean, member_casual
),
ranked AS (
  SELECT
     start_station_name_clean,
     member_casual,
     total_rides,
     RANK() OVER(
      PARTITION BY member_casual
      ORDER BY total_rides DESC
     ) AS total_rides_rank
  FROM start_station_data
)
SELECT *
FROM ranked
WHERE total_rides_rank <= 10
ORDER BY total_rides_rank;