-- Column profile of ref.city
SELECT 'ref.city.city_id' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN city_id IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT city_id) AS distinct_count,
       CAST(MIN(city_id) AS nvarchar(40)) AS min_value, CAST(MAX(city_id) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(city_id AS nvarchar(40)) FROM ref.city WHERE city_id IS NOT NULL GROUP BY city_id ORDER BY COUNT(*) DESC, city_id) AS top_value
FROM ref.city
UNION ALL
SELECT 'ref.city.city_name' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN city_name IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT city_name) AS distinct_count,
       CAST(MIN(city_name) AS nvarchar(40)) AS min_value, CAST(MAX(city_name) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(city_name AS nvarchar(40)) FROM ref.city WHERE city_name IS NOT NULL GROUP BY city_name ORDER BY COUNT(*) DESC, city_name) AS top_value
FROM ref.city
UNION ALL
SELECT 'ref.city.country' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN country IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT country) AS distinct_count,
       CAST(MIN(country) AS nvarchar(40)) AS min_value, CAST(MAX(country) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(country AS nvarchar(40)) FROM ref.city WHERE country IS NOT NULL GROUP BY country ORDER BY COUNT(*) DESC, country) AS top_value
FROM ref.city;
