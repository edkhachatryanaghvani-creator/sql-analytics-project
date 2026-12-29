-- A close date before the open date is impossible, so it is treated as unknown.
CREATE VIEW dw.vw_Repair AS
SELECT repair_id, vehicle_id, workshop_id, opened_date,
       CASE WHEN closed_date < opened_date THEN NULL ELSE closed_date END AS closed_date,
       repair_type, labour_cost_eur, is_warranty
FROM workshop.repair;
