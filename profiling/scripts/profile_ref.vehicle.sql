-- Column profile of ref.vehicle
SELECT 'ref.vehicle.vehicle_id' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN vehicle_id IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT vehicle_id) AS distinct_count,
       CAST(MIN(vehicle_id) AS nvarchar(40)) AS min_value, CAST(MAX(vehicle_id) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(vehicle_id AS nvarchar(40)) FROM ref.vehicle WHERE vehicle_id IS NOT NULL GROUP BY vehicle_id ORDER BY COUNT(*) DESC, vehicle_id) AS top_value
FROM ref.vehicle
UNION ALL
SELECT 'ref.vehicle.model_id' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN model_id IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT model_id) AS distinct_count,
       CAST(MIN(model_id) AS nvarchar(40)) AS min_value, CAST(MAX(model_id) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(model_id AS nvarchar(40)) FROM ref.vehicle WHERE model_id IS NOT NULL GROUP BY model_id ORDER BY COUNT(*) DESC, model_id) AS top_value
FROM ref.vehicle
UNION ALL
SELECT 'ref.vehicle.build_year' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN build_year IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT build_year) AS distinct_count,
       CAST(MIN(build_year) AS nvarchar(40)) AS min_value, CAST(MAX(build_year) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(build_year AS nvarchar(40)) FROM ref.vehicle WHERE build_year IS NOT NULL GROUP BY build_year ORDER BY COUNT(*) DESC, build_year) AS top_value
FROM ref.vehicle;
