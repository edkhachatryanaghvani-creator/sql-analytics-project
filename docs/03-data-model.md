# Data model
Grain: one row per car in `ref.vehicle`, per sale, advert, repair, part order and insurance request.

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
```
