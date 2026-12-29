-- Impossible mileage, known issue (expected: >0, blanked in dw)
SELECT COUNT(*) AS bad_rows FROM market.listing WHERE mileage_km > 500000;
