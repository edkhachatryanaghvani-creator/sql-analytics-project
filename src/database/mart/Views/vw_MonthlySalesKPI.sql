CREATE VIEW mart.vw_MonthlySalesKPI AS
SELECT s.sale_year, s.sale_month, c.is_chinese_brand, COUNT(*) AS cars_sold,
       SUM(s.sale_price_eur) AS revenue_eur, SUM(s.gross_profit_eur) AS gross_profit_eur,
       SUM(s.gross_profit_eur) / NULLIF(SUM(s.sale_price_eur), 0) AS gross_margin_pct
FROM dw.vw_Sale AS s
JOIN dw.vw_Car AS c ON c.vehicle_id = s.vehicle_id
GROUP BY s.sale_year, s.sale_month, c.is_chinese_brand;
