-- Column profile of dealer.sale
SELECT 'dealer.sale.sale_id' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN sale_id IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT sale_id) AS distinct_count,
       CAST(MIN(sale_id) AS nvarchar(40)) AS min_value, CAST(MAX(sale_id) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(sale_id AS nvarchar(40)) FROM dealer.sale WHERE sale_id IS NOT NULL GROUP BY sale_id ORDER BY COUNT(*) DESC, sale_id) AS top_value
FROM dealer.sale
UNION ALL
SELECT 'dealer.sale.vehicle_id' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN vehicle_id IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT vehicle_id) AS distinct_count,
       CAST(MIN(vehicle_id) AS nvarchar(40)) AS min_value, CAST(MAX(vehicle_id) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(vehicle_id AS nvarchar(40)) FROM dealer.sale WHERE vehicle_id IS NOT NULL GROUP BY vehicle_id ORDER BY COUNT(*) DESC, vehicle_id) AS top_value
FROM dealer.sale
UNION ALL
SELECT 'dealer.sale.dealer_id' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN dealer_id IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT dealer_id) AS distinct_count,
       CAST(MIN(dealer_id) AS nvarchar(40)) AS min_value, CAST(MAX(dealer_id) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(dealer_id AS nvarchar(40)) FROM dealer.sale WHERE dealer_id IS NOT NULL GROUP BY dealer_id ORDER BY COUNT(*) DESC, dealer_id) AS top_value
FROM dealer.sale
UNION ALL
SELECT 'dealer.sale.stock_date' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN stock_date IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT stock_date) AS distinct_count,
       CAST(MIN(stock_date) AS nvarchar(40)) AS min_value, CAST(MAX(stock_date) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(stock_date AS nvarchar(40)) FROM dealer.sale WHERE stock_date IS NOT NULL GROUP BY stock_date ORDER BY COUNT(*) DESC, stock_date) AS top_value
FROM dealer.sale
UNION ALL
SELECT 'dealer.sale.sale_date' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN sale_date IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT sale_date) AS distinct_count,
       CAST(MIN(sale_date) AS nvarchar(40)) AS min_value, CAST(MAX(sale_date) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(sale_date AS nvarchar(40)) FROM dealer.sale WHERE sale_date IS NOT NULL GROUP BY sale_date ORDER BY COUNT(*) DESC, sale_date) AS top_value
FROM dealer.sale
UNION ALL
SELECT 'dealer.sale.list_price_eur' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN list_price_eur IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT list_price_eur) AS distinct_count,
       CAST(MIN(list_price_eur) AS nvarchar(40)) AS min_value, CAST(MAX(list_price_eur) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(list_price_eur AS nvarchar(40)) FROM dealer.sale WHERE list_price_eur IS NOT NULL GROUP BY list_price_eur ORDER BY COUNT(*) DESC, list_price_eur) AS top_value
FROM dealer.sale
UNION ALL
SELECT 'dealer.sale.discount_eur' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN discount_eur IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT discount_eur) AS distinct_count,
       CAST(MIN(discount_eur) AS nvarchar(40)) AS min_value, CAST(MAX(discount_eur) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(discount_eur AS nvarchar(40)) FROM dealer.sale WHERE discount_eur IS NOT NULL GROUP BY discount_eur ORDER BY COUNT(*) DESC, discount_eur) AS top_value
FROM dealer.sale
UNION ALL
SELECT 'dealer.sale.sale_price_eur' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN sale_price_eur IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT sale_price_eur) AS distinct_count,
       CAST(MIN(sale_price_eur) AS nvarchar(40)) AS min_value, CAST(MAX(sale_price_eur) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(sale_price_eur AS nvarchar(40)) FROM dealer.sale WHERE sale_price_eur IS NOT NULL GROUP BY sale_price_eur ORDER BY COUNT(*) DESC, sale_price_eur) AS top_value
FROM dealer.sale
UNION ALL
SELECT 'dealer.sale.dealer_cost_eur' AS column_name, COUNT(*) AS rows_count,
       CAST(100.0 * SUM(CASE WHEN dealer_cost_eur IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS decimal(5,1)) AS null_pct,
       COUNT(DISTINCT dealer_cost_eur) AS distinct_count,
       CAST(MIN(dealer_cost_eur) AS nvarchar(40)) AS min_value, CAST(MAX(dealer_cost_eur) AS nvarchar(40)) AS max_value,
       (SELECT TOP (1) CAST(dealer_cost_eur AS nvarchar(40)) FROM dealer.sale WHERE dealer_cost_eur IS NOT NULL GROUP BY dealer_cost_eur ORDER BY COUNT(*) DESC, dealer_cost_eur) AS top_value
FROM dealer.sale;
