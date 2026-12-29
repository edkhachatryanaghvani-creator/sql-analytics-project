-- Sold before arriving (expected: 0)
SELECT COUNT(*) AS bad_rows FROM dealer.sale WHERE sale_date < stock_date;
