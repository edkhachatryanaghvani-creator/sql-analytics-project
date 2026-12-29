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
