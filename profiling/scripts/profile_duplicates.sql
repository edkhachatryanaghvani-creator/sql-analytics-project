-- Adverts repeated under a new listing_id
SELECT COUNT(*) - COUNT(DISTINCT CONCAT(vehicle_id,'|',city_id,'|',listed_date,'|',mileage_km,'|',asking_price_eur,'|',sold_date,'|',sold_price_eur)) AS repeated_adverts
FROM market.listing;
