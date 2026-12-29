CREATE TABLE ref.city (
    city_id int NOT NULL,
    city_name nvarchar(100) NULL,
    country nvarchar(100) NULL,
    CONSTRAINT PK_ref_city PRIMARY KEY (city_id)
);
