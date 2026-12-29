-- Clean view has no impossible mileage (expected: 0)
SELECT COUNT(*) AS bad_rows FROM dw.vw_Listing WHERE mileage_km > 500000;
