CREATE TABLE ref.model (
    model_id int NOT NULL,
    brand_id int NULL,
    model_name nvarchar(100) NULL,
    body_type nvarchar(100) NULL,
    fuel_type nvarchar(100) NULL,
    list_price_eur decimal(12,2) NULL,
    ev_built_in_china int NULL,
    CONSTRAINT PK_ref_model PRIMARY KEY (model_id),
    CONSTRAINT FK_ref_model_brand_id FOREIGN KEY (brand_id) REFERENCES ref.brand (brand_id)
);
