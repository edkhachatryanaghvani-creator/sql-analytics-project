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
