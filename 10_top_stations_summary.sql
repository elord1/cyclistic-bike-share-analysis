CREATE OR REPLACE TABLE `cyclistic_trips.top_stations_summary` AS
WITH station_counts AS (
  SELECT
    start_station_name_clean,
    member_casual,
    COUNT(*) AS total_rides
  FROM `cyclistic_trips.cleaned_trips`
  WHERE start_station_name_clean != 'Unknown'
  GROUP BY start_station_name_clean, member_casual
),
ranked AS (
  SELECT
    *,
    RANK() OVER (
      PARTITION BY member_casual
      ORDER BY total_rides DESC
    ) AS station_rank
  FROM station_counts
)
SELECT *
FROM ranked
WHERE station_rank <= 10
ORDER BY member_casual, station_rank;
