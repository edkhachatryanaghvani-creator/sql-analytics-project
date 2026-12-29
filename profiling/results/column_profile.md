# Data profiling report
| Table.Column | Rows | Null % | Distinct | Min | Max | Top value | Finding | Action |
|---|---|---|---|---|---|---|---|---|
| dealer.dealer.dealer_id | 60 | 0.0 | 60 | 1 | 60 | 1 | - | - |
| dealer.dealer.dealer_name | 60 | 0.0 | 60 | Dealer 001 | Dealer 060 | Dealer 001 | - | - |
| dealer.dealer.city_id | 60 | 0.0 | 11 | 1 | 11 | 6 | - | - |
| dealer.dealer_brand.dealer_id | 153 | 0.0 | 60 | 1 | 60 | 1 | - | - |
| dealer.dealer_brand.brand_id | 153 | 0.0 | 12 | 1 | 12 | 3 | - | - |
| dealer.dealer_brand.start_date | 153 | 0.0 | 33 | 2021-01-01 | 2024-10-16 | 2021-01-01 | - | - |
| dealer.sale.sale_id | 30000 | 0.0 | 30000 | 1 | 30000 | 1 | - | - |
| dealer.sale.vehicle_id | 30000 | 0.0 | 30000 | 1 | 30000 | 1 | - | - |
| dealer.sale.dealer_id | 30000 | 0.0 | 60 | 1 | 60 | 30 | - | - |
| dealer.sale.stock_date | 30000 | 0.0 | 1919 | 2020-05-04 | 2025-12-20 | 2023-11-29 | - | - |
| dealer.sale.sale_date | 30000 | 0.0 | 1826 | 2021-01-01 | 2025-12-31 | 2021-09-02 | - | - |
| dealer.sale.list_price_eur | 30000 | 0.0 | 4753 | 17790.0 | 71570.0 | 40560.0 | - | - |
| dealer.sale.discount_eur | 30000 | 0.0 | 726 | 0.0 | 9200.0 | 0.0 | - | - |
| dealer.sale.sale_price_eur | 30000 | 0.0 | 4606 | 15600.0 | 68300.0 | 39550.0 | - | - |
| dealer.sale.dealer_cost_eur | 30000 | 0.0 | 4352 | 13260.0 | 63810.0 | 17980.0 | - | - |
| insurer.quote.quote_id | 13436 | 0.0 | 13436 | 1 | 13436 | 1 | - | - |
| insurer.quote.vehicle_id | 13436 | 0.0 | 13436 | 4 | 30000 | 4 | - | - |
| insurer.quote.quote_date | 13436 | 0.0 | 1824 | 2021-01-01 | 2025-12-31 | 2021-06-07 | - | - |
| insurer.quote.full_cover_offered | 13436 | 0.0 | 2 | 0 | 1 | 1 | - | - |
| insurer.quote.annual_premium_eur | 13436 | 2.8 | 1515 | 361.0 | 2267.0 | 1145.0 | - | - |
| market.listing.listing_id | 9299 | 0.0 | 9299 | 1 | 9299 | 1 | repeated adverts under new ids | removed in dw.vw_Listing |
| market.listing.vehicle_id | 9299 | 0.0 | 9149 | 5 | 26747 | 46 | - | - |
| market.listing.city_id | 9299 | 0.0 | 11 | 1 | 11 | 6 | - | - |
| market.listing.listed_date | 9299 | 0.0 | 1505 | 2021-07-15 | 2025-12-31 | 2025-12-26 | - | - |
| market.listing.mileage_km | 9299 | 2.0 | 8231 | 500.0 | 6086400.0 | 11081.0 | about 2% empty; 25 values x100 | empty kept, >500000 blanked |
| market.listing.asking_price_eur | 9299 | 0.0 | 3478 | 7820.0 | 67770.0 | 25150.0 | - | - |
| market.listing.sold_date | 9299 | 6.0 | 1456 | 2021-08-15 | 2025-12-31 | 2025-08-12 | empty = not sold yet | keep |
| market.listing.sold_price_eur | 9299 | 6.0 | 3307 | 8110.0 | 62070.0 | 30470.0 | - | - |
| ref.brand.brand_id | 12 | 0.0 | 12 | 1 | 12 | 1 | - | - |
| ref.brand.brand_name | 12 | 0.0 | 12 | BMW | Volvo | BMW | - | - |
| ref.brand.brand_country | 12 | 0.0 | 6 | China | United Kingdom | China | - | - |
| ref.brand.owner_country | 12 | 0.0 | 4 | China | Netherlands | China | - | - |
| ref.brand.exit_date | 12 | 91.7 | 1 | 2025-06-30 | 2025-06-30 | 2025-06-30 | - | - |
| ref.brand.is_chinese_brand | 12 | 0.0 | 2 | 0 | 1 | 0 | - | - |
| ref.city.city_id | 11 | 0.0 | 11 | 1 | 11 | 1 | - | - |
| ref.city.city_name | 11 | 0.0 | 11 | Amsterdam | Rotterdam | Amsterdam | - | - |
| ref.city.country | 11 | 0.0 | 5 | France | Spain | Germany | - | - |
| ref.model.model_id | 33 | 0.0 | 33 | 1 | 33 | 1 | - | - |
| ref.model.brand_id | 33 | 0.0 | 12 | 1 | 12 | 1 | - | - |
| ref.model.model_name | 33 | 0.0 | 33 | 208 | i4 | 208 | - | - |
| ref.model.body_type | 33 | 0.0 | 4 | Hatchback | Wagon | SUV | - | - |
| ref.model.fuel_type | 33 | 0.0 | 4 | Diesel | Petrol | Electric | - | - |
| ref.model.list_price_eur | 33 | 0.0 | 23 | 19000 | 59000 | 37000 | - | - |
| ref.model.ev_built_in_china | 33 | 0.0 | 2 | 0 | 1 | 0 | - | - |
| ref.tariff.brand_id | 5 | 0.0 | 5 | 7 | 12 | 7 | - | - |
| ref.tariff.valid_from_date | 5 | 0.0 | 1 | 2024-10-30 | 2024-10-30 | 2024-10-30 | - | - |
| ref.tariff.extra_duty_pct | 5 | 0.0 | 4 | 17.0 | 35.3 | 20.7 | - | - |
| ref.vehicle.vehicle_id | 30000 | 0.0 | 30000 | 1 | 30000 | 1 | - | - |
| ref.vehicle.model_id | 30000 | 0.0 | 33 | 1 | 33 | 7 | - | - |
| ref.vehicle.build_year | 30000 | 0.0 | 6 | 2020 | 2025 | 2022 | - | - |
| workshop.part_order.part_order_id | 10500 | 0.0 | 10500 | 1 | 10500 | 1 | - | - |
| workshop.part_order.repair_id | 10500 | 0.0 | 10500 | 3 | 16266 | 3 | - | - |
| workshop.part_order.part_category | 10500 | 0.0 | 4 | Body | Mechanical | Mechanical | - | - |
| workshop.part_order.order_date | 10500 | 0.0 | 1665 | 2021-01-17 | 2025-12-31 | 2024-09-08 | - | - |
| workshop.part_order.received_date | 10500 | 1.0 | 1655 | 2021-01-30 | 2025-12-31 | 2025-02-14 | - | - |
| workshop.part_order.part_cost_eur | 10500 | 0.0 | 9541 | 11.76 | 4679.77 | 99.65 | - | - |
| workshop.repair.repair_id | 16266 | 0.0 | 16266 | 1 | 16266 | 1 | - | - |
| workshop.repair.vehicle_id | 16266 | 0.0 | 11659 | 2 | 29709 | 978 | - | - |
| workshop.repair.workshop_id | 16266 | 0.0 | 33 | 1 | 33 | 6 | - | - |
| workshop.repair.opened_date | 16266 | 0.0 | 1726 | 2021-01-17 | 2025-12-31 | 2024-09-08 | - | - |
| workshop.repair.closed_date | 16266 | 0.8 | 1709 | 2021-01-21 | 2025-12-31 | 2025-08-03 | 40 before opened_date | blanked in dw |
| workshop.repair.repair_type | 16266 | 0.0 | 4 | Body | Mechanical | Maintenance | - | - |
| workshop.repair.labour_cost_eur | 16266 | 0.0 | 13156 | 16.29 | 2130.52 | 102.55 | - | - |
| workshop.repair.is_warranty | 16266 | 0.0 | 2 | 0 | 1 | 1 | - | - |
| workshop.workshop.workshop_id | 33 | 0.0 | 33 | 1 | 33 | 1 | - | - |
| workshop.workshop.workshop_name | 33 | 0.0 | 33 | Workshop 01 | Workshop 33 | Workshop 01 | - | - |
| workshop.workshop.city_id | 33 | 0.0 | 11 | 1 | 11 | 1 | - | - |
