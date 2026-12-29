CREATE TABLE workshop.repair (
    repair_id int NOT NULL,
    vehicle_id int NULL,
    workshop_id int NULL,
    opened_date date NULL,
    closed_date date NULL,
    repair_type nvarchar(100) NULL,
    labour_cost_eur decimal(12,2) NULL,
    is_warranty int NULL,
    CONSTRAINT PK_workshop_repair PRIMARY KEY (repair_id),
    CONSTRAINT FK_workshop_repair_vehicle_id FOREIGN KEY (vehicle_id) REFERENCES ref.vehicle (vehicle_id),
    CONSTRAINT FK_workshop_repair_workshop_id FOREIGN KEY (workshop_id) REFERENCES workshop.workshop (workshop_id)
);
