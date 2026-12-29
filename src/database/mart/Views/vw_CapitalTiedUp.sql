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
