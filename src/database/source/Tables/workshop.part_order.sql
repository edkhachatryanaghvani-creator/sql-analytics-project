CREATE TABLE workshop.part_order (
    part_order_id int NOT NULL,
    repair_id int NULL,
    part_category nvarchar(100) NULL,
    order_date date NULL,
    received_date date NULL,
    part_cost_eur decimal(12,2) NULL,
    CONSTRAINT PK_workshop_part_order PRIMARY KEY (part_order_id),
    CONSTRAINT FK_workshop_part_order_repair_id FOREIGN KEY (repair_id) REFERENCES workshop.repair (repair_id)
);
