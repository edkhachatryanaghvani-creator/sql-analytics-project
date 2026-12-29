-- Column profile of workshop.part_order
SELECT 'workshop.part_order.part_order_id' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN part_order_id IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT part_order_id) AS distinct_count,
       CAST(MIN(part_order_id) AS nvarchar(40)) AS min_value, CAST(MAX(part_order_id) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(part_order_id AS nvarchar(40)) FROM workshop.part_order WHERE part_order_id IS NOT NULL GROUP BY part_order_id ORDER BY COUNT(*) DESC, part_order_id) AS top_value
FROM workshop.part_order
UNION ALL
SELECT 'workshop.part_order.repair_id' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN repair_id IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT repair_id) AS distinct_count,
       CAST(MIN(repair_id) AS nvarchar(40)) AS min_value, CAST(MAX(repair_id) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(repair_id AS nvarchar(40)) FROM workshop.part_order WHERE repair_id IS NOT NULL GROUP BY repair_id ORDER BY COUNT(*) DESC, repair_id) AS top_value
FROM workshop.part_order
UNION ALL
SELECT 'workshop.part_order.part_category' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN part_category IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT part_category) AS distinct_count,
       CAST(MIN(part_category) AS nvarchar(40)) AS min_value, CAST(MAX(part_category) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(part_category AS nvarchar(40)) FROM workshop.part_order WHERE part_category IS NOT NULL GROUP BY part_category ORDER BY COUNT(*) DESC, part_category) AS top_value
FROM workshop.part_order
UNION ALL
SELECT 'workshop.part_order.order_date' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN order_date IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT order_date) AS distinct_count,
       CAST(MIN(order_date) AS nvarchar(40)) AS min_value, CAST(MAX(order_date) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(order_date AS nvarchar(40)) FROM workshop.part_order WHERE order_date IS NOT NULL GROUP BY order_date ORDER BY COUNT(*) DESC, order_date) AS top_value
FROM workshop.part_order
UNION ALL
SELECT 'workshop.part_order.received_date' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN received_date IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT received_date) AS distinct_count,
       CAST(MIN(received_date) AS nvarchar(40)) AS min_value, CAST(MAX(received_date) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(received_date AS nvarchar(40)) FROM workshop.part_order WHERE received_date IS NOT NULL GROUP BY received_date ORDER BY COUNT(*) DESC, received_date) AS top_value
FROM workshop.part_order
UNION ALL
SELECT 'workshop.part_order.part_cost_eur' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN part_cost_eur IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT part_cost_eur) AS distinct_count,
       CAST(MIN(part_cost_eur) AS nvarchar(40)) AS min_value, CAST(MAX(part_cost_eur) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(part_cost_eur AS nvarchar(40)) FROM workshop.part_order WHERE part_cost_eur IS NOT NULL GROUP BY part_cost_eur ORDER BY COUNT(*) DESC, part_cost_eur) AS top_value
FROM workshop.part_order;
