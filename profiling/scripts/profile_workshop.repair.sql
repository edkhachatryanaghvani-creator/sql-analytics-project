-- Column profile of workshop.repair
SELECT 'workshop.repair.repair_id' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN repair_id IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT repair_id) AS distinct_count,
       CAST(MIN(repair_id) AS nvarchar(40)) AS min_value, CAST(MAX(repair_id) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(repair_id AS nvarchar(40)) FROM workshop.repair WHERE repair_id IS NOT NULL GROUP BY repair_id ORDER BY COUNT(*) DESC, repair_id) AS top_value
FROM workshop.repair
UNION ALL
SELECT 'workshop.repair.vehicle_id' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN vehicle_id IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT vehicle_id) AS distinct_count,
       CAST(MIN(vehicle_id) AS nvarchar(40)) AS min_value, CAST(MAX(vehicle_id) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(vehicle_id AS nvarchar(40)) FROM workshop.repair WHERE vehicle_id IS NOT NULL GROUP BY vehicle_id ORDER BY COUNT(*) DESC, vehicle_id) AS top_value
FROM workshop.repair
UNION ALL
SELECT 'workshop.repair.workshop_id' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN workshop_id IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT workshop_id) AS distinct_count,
       CAST(MIN(workshop_id) AS nvarchar(40)) AS min_value, CAST(MAX(workshop_id) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(workshop_id AS nvarchar(40)) FROM workshop.repair WHERE workshop_id IS NOT NULL GROUP BY workshop_id ORDER BY COUNT(*) DESC, workshop_id) AS top_value
FROM workshop.repair
UNION ALL
SELECT 'workshop.repair.opened_date' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN opened_date IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT opened_date) AS distinct_count,
       CAST(MIN(opened_date) AS nvarchar(40)) AS min_value, CAST(MAX(opened_date) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(opened_date AS nvarchar(40)) FROM workshop.repair WHERE opened_date IS NOT NULL GROUP BY opened_date ORDER BY COUNT(*) DESC, opened_date) AS top_value
FROM workshop.repair
UNION ALL
SELECT 'workshop.repair.closed_date' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN closed_date IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT closed_date) AS distinct_count,
       CAST(MIN(closed_date) AS nvarchar(40)) AS min_value, CAST(MAX(closed_date) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(closed_date AS nvarchar(40)) FROM workshop.repair WHERE closed_date IS NOT NULL GROUP BY closed_date ORDER BY COUNT(*) DESC, closed_date) AS top_value
FROM workshop.repair
UNION ALL
SELECT 'workshop.repair.repair_type' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN repair_type IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT repair_type) AS distinct_count,
       CAST(MIN(repair_type) AS nvarchar(40)) AS min_value, CAST(MAX(repair_type) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(repair_type AS nvarchar(40)) FROM workshop.repair WHERE repair_type IS NOT NULL GROUP BY repair_type ORDER BY COUNT(*) DESC, repair_type) AS top_value
FROM workshop.repair
UNION ALL
SELECT 'workshop.repair.labour_cost_eur' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN labour_cost_eur IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT labour_cost_eur) AS distinct_count,
       CAST(MIN(labour_cost_eur) AS nvarchar(40)) AS min_value, CAST(MAX(labour_cost_eur) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(labour_cost_eur AS nvarchar(40)) FROM workshop.repair WHERE labour_cost_eur IS NOT NULL GROUP BY labour_cost_eur ORDER BY COUNT(*) DESC, labour_cost_eur) AS top_value
FROM workshop.repair
UNION ALL
SELECT 'workshop.repair.is_warranty' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN is_warranty IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT is_warranty) AS distinct_count,
       CAST(MIN(is_warranty) AS nvarchar(40)) AS min_value, CAST(MAX(is_warranty) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(is_warranty AS nvarchar(40)) FROM workshop.repair WHERE is_warranty IS NOT NULL GROUP BY is_warranty ORDER BY COUNT(*) DESC, is_warranty) AS top_value
FROM workshop.repair;
