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
