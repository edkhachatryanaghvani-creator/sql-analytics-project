CREATE TABLE ref.vehicle (
    vehicle_id int NOT NULL,
    model_id int NULL,
    build_year int NULL,
    CONSTRAINT PK_ref_vehicle PRIMARY KEY (vehicle_id),
    CONSTRAINT FK_ref_vehicle_model_id FOREIGN KEY (model_id) REFERENCES ref.model (model_id)
);
