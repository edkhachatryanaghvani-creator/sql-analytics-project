CREATE TABLE ref.tariff (
    brand_id int NOT NULL,
    valid_from_date date NOT NULL,
    extra_duty_pct decimal(5,2) NULL,
    CONSTRAINT PK_ref_tariff PRIMARY KEY (brand_id, valid_from_date),
    CONSTRAINT FK_ref_tariff_brand_id FOREIGN KEY (brand_id) REFERENCES ref.brand (brand_id)
);
