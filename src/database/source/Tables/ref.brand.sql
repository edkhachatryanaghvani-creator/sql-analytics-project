CREATE TABLE ref.brand (
    brand_id int NOT NULL,
    brand_name nvarchar(100) NULL,
    brand_country nvarchar(100) NULL,
    owner_country nvarchar(100) NULL,
    exit_date date NULL,
    is_chinese_brand int NULL,
    CONSTRAINT PK_ref_brand PRIMARY KEY (brand_id)
);
