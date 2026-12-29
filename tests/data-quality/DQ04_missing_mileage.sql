-- Adverts without mileage, known issue (expected: >0, report it)
SELECT COUNT(*) AS bad_rows FROM market.listing WHERE mileage_km IS NULL;
