-- Column profile of insurer.quote
SELECT 'insurer.quote.quote_id' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN quote_id IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT quote_id) AS distinct_count,
       CAST(MIN(quote_id) AS nvarchar(40)) AS min_value, CAST(MAX(quote_id) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(quote_id AS nvarchar(40)) FROM insurer.quote WHERE quote_id IS NOT NULL GROUP BY quote_id ORDER BY COUNT(*) DESC, quote_id) AS top_value
FROM insurer.quote
UNION ALL
SELECT 'insurer.quote.vehicle_id' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN vehicle_id IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT vehicle_id) AS distinct_count,
       CAST(MIN(vehicle_id) AS nvarchar(40)) AS min_value, CAST(MAX(vehicle_id) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(vehicle_id AS nvarchar(40)) FROM insurer.quote WHERE vehicle_id IS NOT NULL GROUP BY vehicle_id ORDER BY COUNT(*) DESC, vehicle_id) AS top_value
FROM insurer.quote
UNION ALL
SELECT 'insurer.quote.quote_date' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN quote_date IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT quote_date) AS distinct_count,
       CAST(MIN(quote_date) AS nvarchar(40)) AS min_value, CAST(MAX(quote_date) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(quote_date AS nvarchar(40)) FROM insurer.quote WHERE quote_date IS NOT NULL GROUP BY quote_date ORDER BY COUNT(*) DESC, quote_date) AS top_value
FROM insurer.quote
UNION ALL
SELECT 'insurer.quote.full_cover_offered' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN full_cover_offered IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT full_cover_offered) AS distinct_count,
       CAST(MIN(full_cover_offered) AS nvarchar(40)) AS min_value, CAST(MAX(full_cover_offered) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(full_cover_offered AS nvarchar(40)) FROM insurer.quote WHERE full_cover_offered IS NOT NULL GROUP BY full_cover_offered ORDER BY COUNT(*) DESC, full_cover_offered) AS top_value
FROM insurer.quote
UNION ALL
SELECT 'insurer.quote.annual_premium_eur' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN annual_premium_eur IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT annual_premium_eur) AS distinct_count,
       CAST(MIN(annual_premium_eur) AS nvarchar(40)) AS min_value, CAST(MAX(annual_premium_eur) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(annual_premium_eur AS nvarchar(40)) FROM insurer.quote WHERE annual_premium_eur IS NOT NULL GROUP BY annual_premium_eur ORDER BY COUNT(*) DESC, annual_premium_eur) AS top_value
FROM insurer.quote;
