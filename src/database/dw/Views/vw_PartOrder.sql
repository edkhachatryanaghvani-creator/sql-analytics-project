CREATE VIEW dw.vw_PartOrder AS
SELECT p.part_order_id, p.repair_id, r.vehicle_id, p.part_category, p.order_date,
       DATEDIFF(day, p.order_date, p.received_date) AS wait_days, p.part_cost_eur
FROM workshop.part_order AS p
JOIN workshop.repair AS r ON r.repair_id = p.repair_id;
