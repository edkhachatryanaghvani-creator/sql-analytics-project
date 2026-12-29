-- One row per real advert: exact repeats (new listing_id) are removed, impossible mileage is blanked.
CREATE VIEW dw.vw_Listing AS
SELECT MIN(listing_id) AS listing_id, vehicle_id, city_id, listed_date,
       CASE WHEN mileage_km > 500000 THEN NULL ELSE mileage_km END AS mileage_km,
       asking_price_eur, sold_date, sold_price_eur
FROM market.listing
GROUP BY vehicle_id, city_id, listed_date, mileage_km, asking_price_eur, sold_date, sold_price_eur;
