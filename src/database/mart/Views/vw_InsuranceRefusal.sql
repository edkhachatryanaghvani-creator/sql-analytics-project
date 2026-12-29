-- P3: how often full insurance is refused.
CREATE VIEW mart.vw_InsuranceRefusal AS
SELECT c.brand_name, c.is_chinese_brand, COUNT(*) AS requests,
       AVG(1.0 - q.full_cover_offered) AS refusal_rate, AVG(q.annual_premium_eur) AS avg_premium_eur
FROM insurer.quote AS q
JOIN dw.vw_Car AS c ON c.vehicle_id = q.vehicle_id
GROUP BY c.brand_name, c.is_chinese_brand;
