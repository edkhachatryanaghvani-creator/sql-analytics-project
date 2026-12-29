CREATE TABLE dealer.dealer_brand (
    dealer_id int NOT NULL,
    brand_id int NOT NULL,
    start_date date NULL,
    CONSTRAINT PK_dealer_dealer_brand PRIMARY KEY (dealer_id, brand_id),
    CONSTRAINT FK_dealer_dealer_brand_dealer_id FOREIGN KEY (dealer_id) REFERENCES dealer.dealer (dealer_id),
    CONSTRAINT FK_dealer_dealer_brand_brand_id FOREIGN KEY (brand_id) REFERENCES ref.brand (brand_id)
);
