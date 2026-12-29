CREATE TABLE market.listing (
    listing_id int NOT NULL,
    vehicle_id int NULL,
    city_id int NULL,
    listed_date date NULL,
    mileage_km int NULL,
    asking_price_eur decimal(12,2) NULL,
    sold_date date NULL,
    sold_price_eur decimal(12,2) NULL,
    CONSTRAINT PK_market_listing PRIMARY KEY (listing_id),
    CONSTRAINT FK_market_listing_vehicle_id FOREIGN KEY (vehicle_id) REFERENCES ref.vehicle (vehicle_id),
    CONSTRAINT FK_market_listing_city_id FOREIGN KEY (city_id) REFERENCES ref.city (city_id)
);
