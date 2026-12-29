-- P4: dealer margin before and after the extra duty, China-built EVs against all other cars.
CREATE VIEW mart.vw_TariffImpact AS
SELECT CASE WHEN c.ev_built_in_china = 1 THEN 'China-built EV' ELSE 'Other cars' END AS car_group,
       CASE WHEN s.sale_date >= '20241030' THEN 'after duty' ELSE 'before duty' END AS period,
       COUNT(*) AS cars_sold, SUM(s.gross_profit_eur) / SUM(s.sale_price_eur) AS gross_margin_pct
FROM dw.vw_Sale AS s
JOIN dw.vw_Car AS c ON c.vehicle_id = s.vehicle_id
GROUP BY CASE WHEN c.ev_built_in_china = 1 THEN 'China-built EV' ELSE 'Other cars' END,
         CASE WHEN s.sale_date >= '20241030' THEN 'after duty' ELSE 'before duty' END;
