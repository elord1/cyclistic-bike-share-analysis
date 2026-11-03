CREATE OR REPLACE TABLE `cyclistic_trips.combined_trips` AS
SELECT * FROM `cyclistic_trips.2025-10`
UNION ALL
SELECT * FROM `cyclistic_trips.2025-11`
UNION ALL
SELECT * FROM `cyclistic_trips.2025-12`
UNION ALL
SELECT * FROM `cyclistic_trips.2026-01`
UNION ALL
SELECT * FROM `cyclistic_trips.2026-02`
UNION ALL
SELECT * FROM `cyclistic_trips.2026-03`
UNION ALL
SELECT * FROM `cyclistic_trips.2026-04`
UNION ALL
SELECT * FROM `cyclistic_trips.2026-05`
UNION ALL
SELECT * FROM `cyclistic_trips.2026-06`
UNION ALL
SELECT * FROM `cyclistic_trips.2026-07`
UNION ALL
SELECT * FROM `cyclistic_trips.2026-08`
UNION ALL
SELECT * FROM `cyclistic_trips.2026-09`
