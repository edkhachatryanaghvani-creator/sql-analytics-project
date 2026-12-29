CREATE VIEW dw.vw_Car AS
SELECT v.vehicle_id, v.build_year, m.model_id, m.model_name, m.body_type, m.fuel_type,
       m.ev_built_in_china, b.brand_id, b.brand_name, b.owner_country, b.is_chinese_brand, b.exit_date
FROM ref.vehicle AS v
JOIN ref.model AS m ON m.model_id = v.model_id
JOIN ref.brand AS b ON b.brand_id = m.brand_id;
