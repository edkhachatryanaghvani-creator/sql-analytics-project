-- Column profile of market.listing
SELECT 'market.listing.listing_id' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN listing_id IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT listing_id) AS distinct_count,
       CAST(MIN(listing_id) AS nvarchar(40)) AS min_value, CAST(MAX(listing_id) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(listing_id AS nvarchar(40)) FROM market.listing WHERE listing_id IS NOT NULL GROUP BY listing_id ORDER BY COUNT(*) DESC, listing_id) AS top_value
FROM market.listing
UNION ALL
SELECT 'market.listing.vehicle_id' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN vehicle_id IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT vehicle_id) AS distinct_count,
       CAST(MIN(vehicle_id) AS nvarchar(40)) AS min_value, CAST(MAX(vehicle_id) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(vehicle_id AS nvarchar(40)) FROM market.listing WHERE vehicle_id IS NOT NULL GROUP BY vehicle_id ORDER BY COUNT(*) DESC, vehicle_id) AS top_value
FROM market.listing
UNION ALL
SELECT 'market.listing.city_id' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN city_id IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT city_id) AS distinct_count,
       CAST(MIN(city_id) AS nvarchar(40)) AS min_value, CAST(MAX(city_id) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(city_id AS nvarchar(40)) FROM market.listing WHERE city_id IS NOT NULL GROUP BY city_id ORDER BY COUNT(*) DESC, city_id) AS top_value
FROM market.listing
UNION ALL
SELECT 'market.listing.listed_date' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN listed_date IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT listed_date) AS distinct_count,
       CAST(MIN(listed_date) AS nvarchar(40)) AS min_value, CAST(MAX(listed_date) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(listed_date AS nvarchar(40)) FROM market.listing WHERE listed_date IS NOT NULL GROUP BY listed_date ORDER BY COUNT(*) DESC, listed_date) AS top_value
FROM market.listing
UNION ALL
SELECT 'market.listing.mileage_km' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN mileage_km IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT mileage_km) AS distinct_count,
       CAST(MIN(mileage_km) AS nvarchar(40)) AS min_value, CAST(MAX(mileage_km) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(mileage_km AS nvarchar(40)) FROM market.listing WHERE mileage_km IS NOT NULL GROUP BY mileage_km ORDER BY COUNT(*) DESC, mileage_km) AS top_value
FROM market.listing
UNION ALL
SELECT 'market.listing.asking_price_eur' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN asking_price_eur IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT asking_price_eur) AS distinct_count,
       CAST(MIN(asking_price_eur) AS nvarchar(40)) AS min_value, CAST(MAX(asking_price_eur) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(asking_price_eur AS nvarchar(40)) FROM market.listing WHERE asking_price_eur IS NOT NULL GROUP BY asking_price_eur ORDER BY COUNT(*) DESC, asking_price_eur) AS top_value
FROM market.listing
UNION ALL
SELECT 'market.listing.sold_date' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN sold_date IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT sold_date) AS distinct_count,
       CAST(MIN(sold_date) AS nvarchar(40)) AS min_value, CAST(MAX(sold_date) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(sold_date AS nvarchar(40)) FROM market.listing WHERE sold_date IS NOT NULL GROUP BY sold_date ORDER BY COUNT(*) DESC, sold_date) AS top_value
FROM market.listing
UNION ALL
SELECT 'market.listing.sold_price_eur' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN sold_price_eur IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT sold_price_eur) AS distinct_count,
       CAST(MIN(sold_price_eur) AS nvarchar(40)) AS min_value, CAST(MAX(sold_price_eur) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(sold_price_eur AS nvarchar(40)) FROM market.listing WHERE sold_price_eur IS NOT NULL GROUP BY sold_price_eur ORDER BY COUNT(*) DESC, sold_price_eur) AS top_value
FROM market.listing;
