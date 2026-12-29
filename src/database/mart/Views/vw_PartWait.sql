-- P2: days waiting for parts (only parts already received).
CREATE VIEW mart.vw_PartWait AS
SELECT YEAR(p.order_date) AS order_year, c.is_chinese_brand, p.part_category,
       COUNT(*) AS orders, AVG(1.0 * p.wait_days) AS avg_wait_days
FROM dw.vw_PartOrder AS p
JOIN dw.vw_Car AS c ON c.vehicle_id = p.vehicle_id
WHERE p.wait_days IS NOT NULL
GROUP BY YEAR(p.order_date), c.is_chinese_brand, p.part_category;
