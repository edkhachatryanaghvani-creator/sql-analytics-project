-- P1: share of the new price asked on the used market, by full years of age.
CREATE VIEW mart.vw_ResaleValue AS
SELECT c.is_chinese_brand, DATEDIFF(day, s.sale_date, l.listed_date) / 365 AS age_years,
       COUNT(*) AS listings, AVG(l.asking_price_eur / s.sale_price_eur) AS price_kept
FROM dw.vw_Listing AS l
JOIN dw.vw_Sale AS s ON s.vehicle_id = l.vehicle_id
JOIN dw.vw_Car AS c ON c.vehicle_id = l.vehicle_id
GROUP BY c.is_chinese_brand, DATEDIFF(day, s.sale_date, l.listed_date) / 365;
