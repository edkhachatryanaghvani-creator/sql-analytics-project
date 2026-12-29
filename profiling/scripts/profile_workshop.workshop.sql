-- Column profile of workshop.workshop
SELECT 'workshop.workshop.workshop_id' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN workshop_id IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT workshop_id) AS distinct_count,
       CAST(MIN(workshop_id) AS nvarchar(40)) AS min_value, CAST(MAX(workshop_id) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(workshop_id AS nvarchar(40)) FROM workshop.workshop WHERE workshop_id IS NOT NULL GROUP BY workshop_id ORDER BY COUNT(*) DESC, workshop_id) AS top_value
FROM workshop.workshop
UNION ALL
SELECT 'workshop.workshop.workshop_name' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN workshop_name IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT workshop_name) AS distinct_count,
       CAST(MIN(workshop_name) AS nvarchar(40)) AS min_value, CAST(MAX(workshop_name) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(workshop_name AS nvarchar(40)) FROM workshop.workshop WHERE workshop_name IS NOT NULL GROUP BY workshop_name ORDER BY COUNT(*) DESC, workshop_name) AS top_value
FROM workshop.workshop
UNION ALL
SELECT 'workshop.workshop.city_id' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN city_id IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT city_id) AS distinct_count,
       CAST(MIN(city_id) AS nvarchar(40)) AS min_value, CAST(MAX(city_id) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(city_id AS nvarchar(40)) FROM workshop.workshop WHERE city_id IS NOT NULL GROUP BY city_id ORDER BY COUNT(*) DESC, city_id) AS top_value
FROM workshop.workshop;
