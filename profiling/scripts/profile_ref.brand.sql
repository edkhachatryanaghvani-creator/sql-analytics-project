-- Column profile of ref.brand
SELECT 'ref.brand.brand_id' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN brand_id IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT brand_id) AS distinct_count,
       CAST(MIN(brand_id) AS nvarchar(40)) AS min_value, CAST(MAX(brand_id) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(brand_id AS nvarchar(40)) FROM ref.brand WHERE brand_id IS NOT NULL GROUP BY brand_id ORDER BY COUNT(*) DESC, brand_id) AS top_value
FROM ref.brand
UNION ALL
SELECT 'ref.brand.brand_name' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN brand_name IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT brand_name) AS distinct_count,
       CAST(MIN(brand_name) AS nvarchar(40)) AS min_value, CAST(MAX(brand_name) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(brand_name AS nvarchar(40)) FROM ref.brand WHERE brand_name IS NOT NULL GROUP BY brand_name ORDER BY COUNT(*) DESC, brand_name) AS top_value
FROM ref.brand
UNION ALL
SELECT 'ref.brand.brand_country' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN brand_country IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT brand_country) AS distinct_count,
       CAST(MIN(brand_country) AS nvarchar(40)) AS min_value, CAST(MAX(brand_country) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(brand_country AS nvarchar(40)) FROM ref.brand WHERE brand_country IS NOT NULL GROUP BY brand_country ORDER BY COUNT(*) DESC, brand_country) AS top_value
FROM ref.brand
UNION ALL
SELECT 'ref.brand.owner_country' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN owner_country IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT owner_country) AS distinct_count,
       CAST(MIN(owner_country) AS nvarchar(40)) AS min_value, CAST(MAX(owner_country) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(owner_country AS nvarchar(40)) FROM ref.brand WHERE owner_country IS NOT NULL GROUP BY owner_country ORDER BY COUNT(*) DESC, owner_country) AS top_value
FROM ref.brand
UNION ALL
SELECT 'ref.brand.exit_date' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN exit_date IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT exit_date) AS distinct_count,
       CAST(MIN(exit_date) AS nvarchar(40)) AS min_value, CAST(MAX(exit_date) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(exit_date AS nvarchar(40)) FROM ref.brand WHERE exit_date IS NOT NULL GROUP BY exit_date ORDER BY COUNT(*) DESC, exit_date) AS top_value
FROM ref.brand
UNION ALL
SELECT 'ref.brand.is_chinese_brand' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN is_chinese_brand IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT is_chinese_brand) AS distinct_count,
       CAST(MIN(is_chinese_brand) AS nvarchar(40)) AS min_value, CAST(MAX(is_chinese_brand) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(is_chinese_brand AS nvarchar(40)) FROM ref.brand WHERE is_chinese_brand IS NOT NULL GROUP BY is_chinese_brand ORDER BY COUNT(*) DESC, is_chinese_brand) AS top_value
FROM ref.brand;
