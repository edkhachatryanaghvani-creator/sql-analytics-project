CREATE TABLE dealer.dealer (
    dealer_id int NOT NULL,
    dealer_name nvarchar(100) NULL,
    city_id int NULL,
    CONSTRAINT PK_dealer_dealer PRIMARY KEY (dealer_id),
    CONSTRAINT FK_dealer_dealer_city_id FOREIGN KEY (city_id) REFERENCES ref.city (city_id)
);
