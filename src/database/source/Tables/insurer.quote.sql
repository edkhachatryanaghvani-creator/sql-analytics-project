CREATE TABLE insurer.quote (
    quote_id int NOT NULL,
    vehicle_id int NULL,
    quote_date date NULL,
    full_cover_offered int NULL,
    annual_premium_eur decimal(12,2) NULL,
    CONSTRAINT PK_insurer_quote PRIMARY KEY (quote_id),
    CONSTRAINT FK_insurer_quote_vehicle_id FOREIGN KEY (vehicle_id) REFERENCES ref.vehicle (vehicle_id)
);
