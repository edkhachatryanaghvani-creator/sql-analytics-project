-- Column profile of ref.model
SELECT 'ref.model.model_id' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN model_id IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT model_id) AS distinct_count,
       CAST(MIN(model_id) AS nvarchar(40)) AS min_value, CAST(MAX(model_id) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(model_id AS nvarchar(40)) FROM ref.model WHERE model_id IS NOT NULL GROUP BY model_id ORDER BY COUNT(*) DESC, model_id) AS top_value
FROM ref.model
UNION ALL
SELECT 'ref.model.brand_id' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN brand_id IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT brand_id) AS distinct_count,
       CAST(MIN(brand_id) AS nvarchar(40)) AS min_value, CAST(MAX(brand_id) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(brand_id AS nvarchar(40)) FROM ref.model WHERE brand_id IS NOT NULL GROUP BY brand_id ORDER BY COUNT(*) DESC, brand_id) AS top_value
FROM ref.model
UNION ALL
SELECT 'ref.model.model_name' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN model_name IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT model_name) AS distinct_count,
       CAST(MIN(model_name) AS nvarchar(40)) AS min_value, CAST(MAX(model_name) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(model_name AS nvarchar(40)) FROM ref.model WHERE model_name IS NOT NULL GROUP BY model_name ORDER BY COUNT(*) DESC, model_name) AS top_value
FROM ref.model
UNION ALL
SELECT 'ref.model.body_type' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN body_type IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT body_type) AS distinct_count,
       CAST(MIN(body_type) AS nvarchar(40)) AS min_value, CAST(MAX(body_type) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(body_type AS nvarchar(40)) FROM ref.model WHERE body_type IS NOT NULL GROUP BY body_type ORDER BY COUNT(*) DESC, body_type) AS top_value
FROM ref.model
UNION ALL
SELECT 'ref.model.fuel_type' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN fuel_type IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT fuel_type) AS distinct_count,
       CAST(MIN(fuel_type) AS nvarchar(40)) AS min_value, CAST(MAX(fuel_type) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(fuel_type AS nvarchar(40)) FROM ref.model WHERE fuel_type IS NOT NULL GROUP BY fuel_type ORDER BY COUNT(*) DESC, fuel_type) AS top_value
FROM ref.model
UNION ALL
SELECT 'ref.model.list_price_eur' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN list_price_eur IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT list_price_eur) AS distinct_count,
       CAST(MIN(list_price_eur) AS nvarchar(40)) AS min_value, CAST(MAX(list_price_eur) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(list_price_eur AS nvarchar(40)) FROM ref.model WHERE list_price_eur IS NOT NULL GROUP BY list_price_eur ORDER BY COUNT(*) DESC, list_price_eur) AS top_value
FROM ref.model
UNION ALL
SELECT 'ref.model.ev_built_in_china' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN ev_built_in_china IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT ev_built_in_china) AS distinct_count,
       CAST(MIN(ev_built_in_china) AS nvarchar(40)) AS min_value, CAST(MAX(ev_built_in_china) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(ev_built_in_china AS nvarchar(40)) FROM ref.model WHERE ev_built_in_china IS NOT NULL GROUP BY ev_built_in_china ORDER BY COUNT(*) DESC, ev_built_in_china) AS top_value
FROM ref.model;
