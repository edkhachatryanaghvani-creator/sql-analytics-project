-- Column profile of dealer.dealer
SELECT 'dealer.dealer.dealer_id' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN dealer_id IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT dealer_id) AS distinct_count,
       CAST(MIN(dealer_id) AS nvarchar(40)) AS min_value, CAST(MAX(dealer_id) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(dealer_id AS nvarchar(40)) FROM dealer.dealer WHERE dealer_id IS NOT NULL GROUP BY dealer_id ORDER BY COUNT(*) DESC, dealer_id) AS top_value
FROM dealer.dealer
UNION ALL
SELECT 'dealer.dealer.dealer_name' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN dealer_name IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT dealer_name) AS distinct_count,
       CAST(MIN(dealer_name) AS nvarchar(40)) AS min_value, CAST(MAX(dealer_name) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(dealer_name AS nvarchar(40)) FROM dealer.dealer WHERE dealer_name IS NOT NULL GROUP BY dealer_name ORDER BY COUNT(*) DESC, dealer_name) AS top_value
FROM dealer.dealer
UNION ALL
SELECT 'dealer.dealer.city_id' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN city_id IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT city_id) AS distinct_count,
       CAST(MIN(city_id) AS nvarchar(40)) AS min_value, CAST(MAX(city_id) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(city_id AS nvarchar(40)) FROM dealer.dealer WHERE city_id IS NOT NULL GROUP BY city_id ORDER BY COUNT(*) DESC, city_id) AS top_value
FROM dealer.dealer;
