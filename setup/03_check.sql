USE AutoMarket;
SET NOCOUNT ON;
-- data quality
SELECT 'DQ01' AS rule_id, COUNT(*) AS bad_rows FROM dealer.sale s LEFT JOIN ref.vehicle v ON v.vehicle_id = s.vehicle_id WHERE v.vehicle_id IS NULL
UNION ALL SELECT 'DQ02' AS rule_id, COUNT(*) AS bad_rows FROM dealer.sale WHERE sale_price_eur <= 0 OR dealer_cost_eur <= 0
UNION ALL SELECT 'DQ03' AS rule_id, COUNT(*) AS bad_rows FROM dealer.sale WHERE sale_date < stock_date
UNION ALL SELECT 'DQ04' AS rule_id, COUNT(*) AS bad_rows FROM market.listing WHERE mileage_km IS NULL
UNION ALL SELECT 'DQ05' AS rule_id, COUNT(*) AS bad_rows FROM market.listing WHERE mileage_km > 500000
UNION ALL SELECT 'DQ06' AS rule_id, COUNT(*) AS bad_rows FROM workshop.repair WHERE closed_date < opened_date
UNION ALL SELECT 'DQ07' AS rule_id, COUNT(*) AS bad_rows FROM dw.vw_Listing WHERE mileage_km > 500000;
EXEC mart.usp_GetBrandScorecard;
-- Do Chinese cars lose value faster?
SELECT * FROM mart.vw_ResaleValue
ORDER BY age_years, is_chinese_brand;
-- How long do parts take?
SELECT * FROM mart.vw_PartWait
ORDER BY order_year, part_category, is_chinese_brand;
-- Which brands are hard to insure?
SELECT * FROM mart.vw_InsuranceRefusal
ORDER BY refusal_rate DESC;
-- Did the extra duty cut dealer margin?
SELECT * FROM mart.vw_TariffImpact
ORDER BY car_group, period DESC;
-- What happens to prices when a brand leaves?
SELECT * FROM mart.vw_BrandExit
ORDER BY price_kept;
-- Do Chinese brands take sales from other brands?
SELECT * FROM mart.vw_Cannibalisation
ORDER BY dealer_group, sale_year;
-- What is left after holding cost?
SELECT * FROM mart.vw_CapitalTiedUp
ORDER BY avg_net_profit_eur DESC;
