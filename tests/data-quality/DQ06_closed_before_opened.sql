-- Repairs closed before opening, known issue (expected: >0, blanked in dw)
SELECT COUNT(*) AS bad_rows FROM workshop.repair WHERE closed_date < opened_date;
