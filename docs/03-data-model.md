# Data model

## Grain
| Table | One row is |
|---|---|
| dealer.sale | one new car sold by a dealer |
| market.listing | one used-car advert |
| workshop.repair | one repair job |
| workshop.part_order | one part ordered for a repair |
| insurer.quote | one request for full insurance |
| ref.vehicle | one physical car |
| ref.tariff | one brand and duty start date |
| dealer.dealer_brand | one brand sold by one dealer |

![ERD](erd.png)

```mermaid
erDiagram
    ref_city ||--o{ dealer_dealer : city_id
    dealer_dealer ||--o{ dealer_dealer_brand : dealer_id
    ref_brand ||--o{ dealer_dealer_brand : brand_id
    ref_vehicle ||--o{ dealer_sale : vehicle_id
    dealer_dealer ||--o{ dealer_sale : dealer_id
    ref_vehicle ||--o{ insurer_quote : vehicle_id
    ref_vehicle ||--o{ market_listing : vehicle_id
    ref_city ||--o{ market_listing : city_id
    ref_brand ||--o{ ref_model : brand_id
    ref_brand ||--o{ ref_tariff : brand_id
    ref_model ||--o{ ref_vehicle : model_id
    workshop_repair ||--o{ workshop_part_order : repair_id
    ref_vehicle ||--o{ workshop_repair : vehicle_id
    workshop_workshop ||--o{ workshop_repair : workshop_id
    ref_city ||--o{ workshop_workshop : city_id
    dealer_dealer {
        int dealer_id PK
        nvarchar dealer_name
        int city_id FK
    }
    dealer_dealer_brand {
        int dealer_id PK, FK
        int brand_id PK, FK
        date start_date
    }
    dealer_sale {
        int sale_id PK
        int vehicle_id FK
        int dealer_id FK
        date stock_date
        date sale_date
        decimal list_price_eur
        decimal discount_eur
        decimal sale_price_eur
        decimal dealer_cost_eur
    }
    insurer_quote {
        int quote_id PK
        int vehicle_id FK
        date quote_date
        int full_cover_offered
        decimal annual_premium_eur
    }
    market_listing {
        int listing_id PK
        int vehicle_id FK
        int city_id FK
        date listed_date
        int mileage_km
        decimal asking_price_eur
        date sold_date
        decimal sold_price_eur
    }
    ref_brand {
        int brand_id PK
        nvarchar brand_name
        nvarchar brand_country
        nvarchar owner_country
        date exit_date
        int is_chinese_brand
    }
    ref_city {
        int city_id PK
        nvarchar city_name
        nvarchar country
    }
    ref_model {
        int model_id PK
        int brand_id FK
        nvarchar model_name
        nvarchar body_type
        nvarchar fuel_type
        decimal list_price_eur
        int ev_built_in_china
    }
    ref_tariff {
        int brand_id PK, FK
        date valid_from_date PK
        decimal extra_duty_pct
    }
    ref_vehicle {
        int vehicle_id PK
        int model_id FK
        int build_year
    }
    workshop_part_order {
        int part_order_id PK
        int repair_id FK
        nvarchar part_category
        date order_date
        date received_date
        decimal part_cost_eur
    }
    workshop_repair {
        int repair_id PK
        int vehicle_id FK
        int workshop_id FK
        date opened_date
        date closed_date
        nvarchar repair_type
        decimal labour_cost_eur
        int is_warranty
    }
    workshop_workshop {
        int workshop_id PK
        nvarchar workshop_name
        int city_id FK
    }
```
