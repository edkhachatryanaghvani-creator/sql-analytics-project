CREATE TABLE workshop.workshop (
    workshop_id int NOT NULL,
    workshop_name nvarchar(100) NULL,
    city_id int NULL,
    CONSTRAINT PK_workshop_workshop PRIMARY KEY (workshop_id),
    CONSTRAINT FK_workshop_workshop_city_id FOREIGN KEY (city_id) REFERENCES ref.city (city_id)
);
