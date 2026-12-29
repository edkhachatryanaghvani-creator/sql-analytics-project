-- Column profile of dealer.dealer_brand
SELECT 'dealer.dealer_brand.dealer_id' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN dealer_id IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT dealer_id) AS distinct_count,
       CAST(MIN(dealer_id) AS nvarchar(40)) AS min_value, CAST(MAX(dealer_id) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(dealer_id AS nvarchar(40)) FROM dealer.dealer_brand WHERE dealer_id IS NOT NULL GROUP BY dealer_id ORDER BY COUNT(*) DESC, dealer_id) AS top_value
FROM dealer.dealer_brand
UNION ALL
SELECT 'dealer.dealer_brand.brand_id' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN brand_id IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT brand_id) AS distinct_count,
       CAST(MIN(brand_id) AS nvarchar(40)) AS min_value, CAST(MAX(brand_id) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(brand_id AS nvarchar(40)) FROM dealer.dealer_brand WHERE brand_id IS NOT NULL GROUP BY brand_id ORDER BY COUNT(*) DESC, brand_id) AS top_value
FROM dealer.dealer_brand
UNION ALL
SELECT 'dealer.dealer_brand.start_date' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN start_date IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT start_date) AS distinct_count,
       CAST(MIN(start_date) AS nvarchar(40)) AS min_value, CAST(MAX(start_date) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(start_date AS nvarchar(40)) FROM dealer.dealer_brand WHERE start_date IS NOT NULL GROUP BY start_date ORDER BY COUNT(*) DESC, start_date) AS top_value
FROM dealer.dealer_brand;
