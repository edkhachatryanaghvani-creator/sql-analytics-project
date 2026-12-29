-- Column profile of ref.tariff
SELECT 'ref.tariff.brand_id' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN brand_id IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT brand_id) AS distinct_count,
       CAST(MIN(brand_id) AS nvarchar(40)) AS min_value, CAST(MAX(brand_id) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(brand_id AS nvarchar(40)) FROM ref.tariff WHERE brand_id IS NOT NULL GROUP BY brand_id ORDER BY COUNT(*) DESC, brand_id) AS top_value
FROM ref.tariff
UNION ALL
SELECT 'ref.tariff.valid_from_date' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN valid_from_date IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT valid_from_date) AS distinct_count,
       CAST(MIN(valid_from_date) AS nvarchar(40)) AS min_value, CAST(MAX(valid_from_date) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(valid_from_date AS nvarchar(40)) FROM ref.tariff WHERE valid_from_date IS NOT NULL GROUP BY valid_from_date ORDER BY COUNT(*) DESC, valid_from_date) AS top_value
FROM ref.tariff
UNION ALL
SELECT 'ref.tariff.extra_duty_pct' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN extra_duty_pct IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT extra_duty_pct) AS distinct_count,
       CAST(MIN(extra_duty_pct) AS nvarchar(40)) AS min_value, CAST(MAX(extra_duty_pct) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(extra_duty_pct AS nvarchar(40)) FROM ref.tariff WHERE extra_duty_pct IS NOT NULL GROUP BY extra_duty_pct ORDER BY COUNT(*) DESC, extra_duty_pct) AS top_value
FROM ref.tariff;
