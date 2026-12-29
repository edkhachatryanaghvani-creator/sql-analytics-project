-- Row counts
SELECT 'dealer.sale' AS table_name, COUNT(*) AS rows_count FROM dealer.sale
UNION ALL SELECT 'market.listing', COUNT(*) FROM market.listing
UNION ALL SELECT 'workshop.repair', COUNT(*) FROM workshop.repair
UNION ALL SELECT 'workshop.part_order', COUNT(*) FROM workshop.part_order
UNION ALL SELECT 'insurer.quote', COUNT(*) FROM insurer.quote;
-- Missing and extreme values
SELECT COUNT(*) AS adverts, SUM(CASE WHEN mileage_km IS NULL THEN 1 ELSE 0 END) AS mileage_missing,
       MIN(mileage_km) AS mileage_min, MAX(mileage_km) AS mileage_max,
       SUM(CASE WHEN sold_date IS NULL THEN 1 ELSE 0 END) AS not_sold_yet FROM market.listing;
SELECT MIN(sale_price_eur) AS price_min, MAX(sale_price_eur) AS price_max, AVG(sale_price_eur) AS price_avg FROM dealer.sale;
