-- Sale price or cost not positive (expected: 0)
SELECT COUNT(*) AS bad_rows FROM dealer.sale WHERE sale_price_eur <= 0 OR dealer_cost_eur <= 0;
