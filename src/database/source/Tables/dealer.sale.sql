CREATE TABLE dealer.sale (
    sale_id int NOT NULL,
    vehicle_id int NULL,
    dealer_id int NULL,
    stock_date date NULL,
    sale_date date NULL,
    list_price_eur decimal(12,2) NULL,
    discount_eur decimal(12,2) NULL,
    sale_price_eur decimal(12,2) NULL,
    dealer_cost_eur decimal(12,2) NULL,
    CONSTRAINT PK_dealer_sale PRIMARY KEY (sale_id),
    CONSTRAINT FK_dealer_sale_vehicle_id FOREIGN KEY (vehicle_id) REFERENCES ref.vehicle (vehicle_id),
    CONSTRAINT FK_dealer_sale_dealer_id FOREIGN KEY (dealer_id) REFERENCES dealer.dealer (dealer_id)
);
