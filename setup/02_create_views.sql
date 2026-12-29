USE AutoMarket;
GO
CREATE SCHEMA dw;
GO
CREATE SCHEMA mart;
GO
CREATE SCHEMA dq;
GO
CREATE VIEW dw.vw_Car AS
SELECT v.vehicle_id, v.build_year, m.model_id, m.model_name, m.body_type, m.fuel_type,
       m.ev_built_in_china, b.brand_id, b.brand_name, b.owner_country, b.is_chinese_brand, b.exit_date
FROM ref.vehicle AS v
JOIN ref.model AS m ON m.model_id = v.model_id
JOIN ref.brand AS b ON b.brand_id = m.brand_id;
GO
CREATE VIEW dw.vw_Sale AS
SELECT s.sale_id, s.vehicle_id, s.dealer_id, c.country, c.city_name, s.stock_date, s.sale_date,
       YEAR(s.sale_date) AS sale_year, MONTH(s.sale_date) AS sale_month,
       DATEDIFF(day, s.stock_date, s.sale_date) AS days_in_stock,
       s.sale_price_eur, s.dealer_cost_eur, s.discount_eur, s.list_price_eur,
       s.sale_price_eur - s.dealer_cost_eur AS gross_profit_eur
FROM dealer.sale AS s
JOIN dealer.dealer AS d ON d.dealer_id = s.dealer_id
JOIN ref.city AS c ON c.city_id = d.city_id;
GO
-- One row per real advert: exact repeats (new listing_id) are removed, impossible mileage is blanked.
CREATE VIEW dw.vw_Listing AS
SELECT MIN(listing_id) AS listing_id, vehicle_id, city_id, listed_date,
       CASE WHEN mileage_km > 500000 THEN NULL ELSE mileage_km END AS mileage_km,
       asking_price_eur, sold_date, sold_price_eur
FROM market.listing
GROUP BY vehicle_id, city_id, listed_date, mileage_km, asking_price_eur, sold_date, sold_price_eur;
GO
-- A close date before the open date is impossible, so it is treated as unknown.
CREATE VIEW dw.vw_Repair AS
SELECT repair_id, vehicle_id, workshop_id, opened_date,
       CASE WHEN closed_date < opened_date THEN NULL ELSE closed_date END AS closed_date,
       repair_type, labour_cost_eur, is_warranty
FROM workshop.repair;
GO
CREATE VIEW dw.vw_PartOrder AS
SELECT p.part_order_id, p.repair_id, r.vehicle_id, p.part_category, p.order_date,
       DATEDIFF(day, p.order_date, p.received_date) AS wait_days, p.part_cost_eur
FROM workshop.part_order AS p
JOIN workshop.repair AS r ON r.repair_id = p.repair_id;
GO
-- Cost of money frozen in a car on the lot. 8% a year is an assumption.
CREATE FUNCTION mart.fn_HoldingCost (@cost decimal(12,2), @days int)
RETURNS decimal(12,2) AS
BEGIN
    RETURN CAST(@cost * 0.08 * @days / 365.0 AS decimal(12,2));
END;
GO
CREATE VIEW mart.vw_MonthlySalesKPI AS
SELECT s.sale_year, s.sale_month, c.is_chinese_brand, COUNT(*) AS cars_sold,
       SUM(s.sale_price_eur) AS revenue_eur, SUM(s.gross_profit_eur) AS gross_profit_eur,
       SUM(s.gross_profit_eur) / NULLIF(SUM(s.sale_price_eur), 0) AS gross_margin_pct
FROM dw.vw_Sale AS s
JOIN dw.vw_Car AS c ON c.vehicle_id = s.vehicle_id
GROUP BY s.sale_year, s.sale_month, c.is_chinese_brand;
GO
-- P1: share of the new price asked on the used market, by full years of age.
CREATE VIEW mart.vw_ResaleValue AS
SELECT c.is_chinese_brand, DATEDIFF(day, s.sale_date, l.listed_date) / 365 AS age_years,
       COUNT(*) AS listings, AVG(l.asking_price_eur / s.sale_price_eur) AS price_kept
FROM dw.vw_Listing AS l
JOIN dw.vw_Sale AS s ON s.vehicle_id = l.vehicle_id
JOIN dw.vw_Car AS c ON c.vehicle_id = l.vehicle_id
GROUP BY c.is_chinese_brand, DATEDIFF(day, s.sale_date, l.listed_date) / 365;
GO
-- P2: days waiting for parts (only parts already received).
CREATE VIEW mart.vw_PartWait AS
SELECT YEAR(p.order_date) AS order_year, c.is_chinese_brand, p.part_category,
       COUNT(*) AS orders, AVG(1.0 * p.wait_days) AS avg_wait_days
FROM dw.vw_PartOrder AS p
JOIN dw.vw_Car AS c ON c.vehicle_id = p.vehicle_id
WHERE p.wait_days IS NOT NULL
GROUP BY YEAR(p.order_date), c.is_chinese_brand, p.part_category;
GO
-- P3: how often full insurance is refused.
CREATE VIEW mart.vw_InsuranceRefusal AS
SELECT c.brand_name, c.is_chinese_brand, COUNT(*) AS requests,
       AVG(1.0 - q.full_cover_offered) AS refusal_rate, AVG(q.annual_premium_eur) AS avg_premium_eur
FROM insurer.quote AS q
JOIN dw.vw_Car AS c ON c.vehicle_id = q.vehicle_id
GROUP BY c.brand_name, c.is_chinese_brand;
GO
-- P4: dealer margin before and after the extra duty, China-built EVs against all other cars.
CREATE VIEW mart.vw_TariffImpact AS
SELECT CASE WHEN c.ev_built_in_china = 1 THEN 'China-built EV' ELSE 'Other cars' END AS car_group,
       CASE WHEN s.sale_date >= '20241030' THEN 'after duty' ELSE 'before duty' END AS period,
       COUNT(*) AS cars_sold, SUM(s.gross_profit_eur) / SUM(s.sale_price_eur) AS gross_margin_pct
FROM dw.vw_Sale AS s
JOIN dw.vw_Car AS c ON c.vehicle_id = s.vehicle_id
GROUP BY CASE WHEN c.ev_built_in_china = 1 THEN 'China-built EV' ELSE 'Other cars' END,
         CASE WHEN s.sale_date >= '20241030' THEN 'after duty' ELSE 'before duty' END;
GO
-- P5: cars up to 2 years old listed after 2025-06-30: the brand that left against the others.
CREATE VIEW mart.vw_BrandExit AS
SELECT CASE WHEN c.exit_date IS NOT NULL THEN 'brand left the market'
            WHEN c.is_chinese_brand = 1 THEN 'other Chinese' ELSE 'other brands' END AS brand_group,
       COUNT(*) AS listings, AVG(l.asking_price_eur / s.sale_price_eur) AS price_kept
FROM dw.vw_Listing AS l
JOIN dw.vw_Sale AS s ON s.vehicle_id = l.vehicle_id
JOIN dw.vw_Car AS c ON c.vehicle_id = l.vehicle_id
WHERE l.listed_date > '20250630' AND DATEDIFF(day, s.sale_date, l.listed_date) < 730
GROUP BY CASE WHEN c.exit_date IS NOT NULL THEN 'brand left the market'
              WHEN c.is_chinese_brand = 1 THEN 'other Chinese' ELSE 'other brands' END;
GO
-- P6: non-Chinese cars per dealer per year, dealers with and without a Chinese brand.
CREATE VIEW mart.vw_Cannibalisation AS
WITH grp AS (
    SELECT d.dealer_id,
           CASE WHEN EXISTS (SELECT 1 FROM dealer.dealer_brand AS x
                             JOIN ref.brand AS b ON b.brand_id = x.brand_id
                             WHERE x.dealer_id = d.dealer_id AND b.is_chinese_brand = 1)
                THEN 'added a Chinese brand' ELSE 'no Chinese brand' END AS dealer_group
    FROM dealer.dealer AS d
)
SELECT g.dealer_group, s.sale_year,
       1.0 * COUNT(*) / COUNT(DISTINCT s.dealer_id) AS non_chinese_cars_per_dealer
FROM dw.vw_Sale AS s
JOIN dw.vw_Car AS c ON c.vehicle_id = s.vehicle_id
JOIN grp AS g ON g.dealer_id = s.dealer_id
WHERE c.is_chinese_brand = 0
GROUP BY g.dealer_group, s.sale_year;
GO
-- P7: profit left after the cost of keeping the car in stock.
CREATE VIEW mart.vw_CapitalTiedUp AS
SELECT c.brand_name, c.is_chinese_brand, COUNT(*) AS cars_sold,
       AVG(1.0 * s.days_in_stock) AS avg_days_in_stock,
       AVG(s.gross_profit_eur) AS avg_gross_profit_eur,
       AVG(mart.fn_HoldingCost(s.dealer_cost_eur, s.days_in_stock)) AS avg_holding_cost_eur,
       AVG(s.gross_profit_eur - mart.fn_HoldingCost(s.dealer_cost_eur, s.days_in_stock)) AS avg_net_profit_eur
FROM dw.vw_Sale AS s
JOIN dw.vw_Car AS c ON c.vehicle_id = s.vehicle_id
GROUP BY c.brand_name, c.is_chinese_brand;
GO
-- Decision tool: one row per brand. Thresholds are business assumptions, change them with the team.
CREATE VIEW mart.vw_BrandScorecard AS
WITH resale AS (
    SELECT c.brand_name, AVG(l.asking_price_eur / s.sale_price_eur) AS price_kept_year2
    FROM dw.vw_Listing AS l
    JOIN dw.vw_Sale AS s ON s.vehicle_id = l.vehicle_id
    JOIN dw.vw_Car AS c ON c.vehicle_id = l.vehicle_id
    WHERE DATEDIFF(day, s.sale_date, l.listed_date) / 365 = 1
    GROUP BY c.brand_name
), parts AS (
    SELECT c.brand_name, AVG(1.0 * p.wait_days) AS avg_part_wait_days
    FROM dw.vw_PartOrder AS p
    JOIN dw.vw_Car AS c ON c.vehicle_id = p.vehicle_id
    GROUP BY c.brand_name
), left_market AS (
    SELECT brand_name, exit_date FROM ref.brand
)
SELECT k.brand_name, k.is_chinese_brand, k.cars_sold, k.avg_net_profit_eur,
       r.price_kept_year2, p.avg_part_wait_days, i.refusal_rate,
       CASE WHEN m.exit_date IS NOT NULL THEN 'STOP'
            WHEN r.price_kept_year2 < 0.76 OR p.avg_part_wait_days > 10 OR i.refusal_rate > 0.15 THEN 'CAUTION'
            ELSE 'OK' END AS decision
FROM mart.vw_CapitalTiedUp AS k
JOIN left_market AS m ON m.brand_name = k.brand_name
LEFT JOIN resale AS r ON r.brand_name = k.brand_name
LEFT JOIN parts AS p ON p.brand_name = k.brand_name
LEFT JOIN mart.vw_InsuranceRefusal AS i ON i.brand_name = k.brand_name;
GO
CREATE PROCEDURE mart.usp_GetBrandScorecard @decision nvarchar(10) = NULL AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM mart.vw_BrandScorecard
    WHERE @decision IS NULL OR decision = @decision
    ORDER BY avg_net_profit_eur DESC;
END;
GO
