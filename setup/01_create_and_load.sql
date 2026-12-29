-- Creates database AutoMarket and loads the CSV files. Run once.
-- CHANGE the folder below (@dir) to where the data folder is.
IF DB_ID('AutoMarket') IS NULL CREATE DATABASE AutoMarket;
GO
USE AutoMarket;
GO
CREATE SCHEMA ref;
GO
CREATE SCHEMA dealer;
GO
CREATE SCHEMA market;
GO
CREATE SCHEMA workshop;
GO
CREATE SCHEMA insurer;
GO
CREATE TABLE ref.brand (
    brand_id int NOT NULL,
    brand_name nvarchar(100) NULL,
    brand_country nvarchar(100) NULL,
    owner_country nvarchar(100) NULL,
    exit_date date NULL,
    is_chinese_brand int NULL,
    CONSTRAINT PK_ref_brand PRIMARY KEY (brand_id)
);

GO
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

GO
CREATE TABLE ref.city (
    city_id int NOT NULL,
    city_name nvarchar(100) NULL,
    country nvarchar(100) NULL,
    CONSTRAINT PK_ref_city PRIMARY KEY (city_id)
);

GO
CREATE TABLE ref.vehicle (
    vehicle_id int NOT NULL,
    model_id int NULL,
    build_year int NULL,
    CONSTRAINT PK_ref_vehicle PRIMARY KEY (vehicle_id),
    CONSTRAINT FK_ref_vehicle_model_id FOREIGN KEY (model_id) REFERENCES ref.model (model_id)
);

GO
CREATE TABLE ref.tariff (
    brand_id int NOT NULL,
    valid_from_date date NOT NULL,
    extra_duty_pct decimal(5,2) NULL,
    CONSTRAINT PK_ref_tariff PRIMARY KEY (brand_id, valid_from_date),
    CONSTRAINT FK_ref_tariff_brand_id FOREIGN KEY (brand_id) REFERENCES ref.brand (brand_id)
);

GO
CREATE TABLE dealer.dealer (
    dealer_id int NOT NULL,
    dealer_name nvarchar(100) NULL,
    city_id int NULL,
    CONSTRAINT PK_dealer_dealer PRIMARY KEY (dealer_id),
    CONSTRAINT FK_dealer_dealer_city_id FOREIGN KEY (city_id) REFERENCES ref.city (city_id)
);

GO
CREATE TABLE dealer.dealer_brand (
    dealer_id int NOT NULL,
    brand_id int NOT NULL,
    start_date date NULL,
    CONSTRAINT PK_dealer_dealer_brand PRIMARY KEY (dealer_id, brand_id),
    CONSTRAINT FK_dealer_dealer_brand_dealer_id FOREIGN KEY (dealer_id) REFERENCES dealer.dealer (dealer_id),
    CONSTRAINT FK_dealer_dealer_brand_brand_id FOREIGN KEY (brand_id) REFERENCES ref.brand (brand_id)
);

GO
CREATE TABLE dealer.sale (
    sale_id int NOT NULL,
    vehicle_id int NULL,
    dealer_id int NULL,
    stock_date date NULL,
    sale_date date NULL,
    list_price_eur decimal(12,2) NULL,
    discount_eur decimal(12,2) NULL,
    sale_price_eur decimal(12,2) NULL,
    dealer_cost_eur decimal(12,2) NULL,
    CONSTRAINT PK_dealer_sale PRIMARY KEY (sale_id),
    CONSTRAINT FK_dealer_sale_vehicle_id FOREIGN KEY (vehicle_id) REFERENCES ref.vehicle (vehicle_id),
    CONSTRAINT FK_dealer_sale_dealer_id FOREIGN KEY (dealer_id) REFERENCES dealer.dealer (dealer_id)
);

GO
CREATE TABLE market.listing (
    listing_id int NOT NULL,
    vehicle_id int NULL,
    city_id int NULL,
    listed_date date NULL,
    mileage_km int NULL,
    asking_price_eur decimal(12,2) NULL,
    sold_date date NULL,
    sold_price_eur decimal(12,2) NULL,
    CONSTRAINT PK_market_listing PRIMARY KEY (listing_id),
    CONSTRAINT FK_market_listing_vehicle_id FOREIGN KEY (vehicle_id) REFERENCES ref.vehicle (vehicle_id),
    CONSTRAINT FK_market_listing_city_id FOREIGN KEY (city_id) REFERENCES ref.city (city_id)
);

GO
CREATE TABLE workshop.workshop (
    workshop_id int NOT NULL,
    workshop_name nvarchar(100) NULL,
    city_id int NULL,
    CONSTRAINT PK_workshop_workshop PRIMARY KEY (workshop_id),
    CONSTRAINT FK_workshop_workshop_city_id FOREIGN KEY (city_id) REFERENCES ref.city (city_id)
);

GO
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

GO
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

GO
CREATE TABLE insurer.quote (
    quote_id int NOT NULL,
    vehicle_id int NULL,
    quote_date date NULL,
    full_cover_offered int NULL,
    annual_premium_eur decimal(12,2) NULL,
    CONSTRAINT PK_insurer_quote PRIMARY KEY (quote_id),
    CONSTRAINT FK_insurer_quote_vehicle_id FOREIGN KEY (vehicle_id) REFERENCES ref.vehicle (vehicle_id)
);

GO
DECLARE @dir nvarchar(300) = N'C:\AutoMarket\data\';
DECLARE @t TABLE (n int IDENTITY, tbl sysname, f sysname);
INSERT @t (tbl, f) VALUES ('ref.brand','ref_brand.csv'), ('ref.model','ref_model.csv'), ('ref.city','ref_city.csv'), ('ref.vehicle','ref_vehicle.csv'), ('ref.tariff','ref_tariff.csv'), ('dealer.dealer','dealer_dealer.csv'), ('dealer.dealer_brand','dealer_dealer_brand.csv'), ('dealer.sale','dealer_sale.csv'), ('market.listing','market_listing.csv'), ('workshop.workshop','workshop_workshop.csv'), ('workshop.repair','workshop_repair.csv'), ('workshop.part_order','workshop_part_order.csv'), ('insurer.quote','insurer_quote.csv');
DECLARE @i int = 1, @sql nvarchar(max);
WHILE @i <= (SELECT COUNT(*) FROM @t)
BEGIN
    SELECT @sql = N'BULK INSERT ' + tbl + N' FROM ''' + @dir + f + N''' WITH (FORMAT=''CSV'', FIRSTROW=2, ROWTERMINATOR=''0x0a'');'
    FROM @t WHERE n = @i;
    EXEC (@sql);
    SET @i += 1;
END;
GO
