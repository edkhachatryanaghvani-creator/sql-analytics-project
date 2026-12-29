CREATE VIEW dw.vw_Sale AS
SELECT s.sale_id, s.vehicle_id, s.dealer_id, c.country, c.city_name, s.stock_date, s.sale_date,
       YEAR(s.sale_date) AS sale_year, MONTH(s.sale_date) AS sale_month,
       DATEDIFF(day, s.stock_date, s.sale_date) AS days_in_stock,
       s.sale_price_eur, s.dealer_cost_eur, s.discount_eur, s.list_price_eur,
       s.sale_price_eur - s.dealer_cost_eur AS gross_profit_eur
FROM dealer.sale AS s
JOIN dealer.dealer AS d ON d.dealer_id = s.dealer_id
JOIN ref.city AS c ON c.city_id = d.city_id;
