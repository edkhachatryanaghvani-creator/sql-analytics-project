-- Sales without a car (expected: 0)
SELECT COUNT(*) AS bad_rows FROM dealer.sale s LEFT JOIN ref.vehicle v ON v.vehicle_id = s.vehicle_id WHERE v.vehicle_id IS NULL;
