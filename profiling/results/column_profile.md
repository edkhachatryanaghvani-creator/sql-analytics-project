# Data profiling report

Numbers were produced by the scripts in `profiling/scripts/` on SQL Server 2022 (CI run). CSV copy: `profiling/results/column_profile.csv`.

| Table.Column | Rows | Null % | Distinct | Min | Max | Top value | Finding | Action |
|---|---|---|---|---|---|---|---|---|
| dealer.dealer.dealer_id | 60 | 0.0 | 60 | 1 | 60 | 1 | unique, no empty values | none |
| dealer.dealer.dealer_name | 60 | 0.0 | 60 | Dealer 001 | Dealer 060 | Dealer 001 | no empty values | none |
| dealer.dealer.city_id | 60 | 0.0 | 11 | 1 | 11 | 6 | no empty values | none |
| dealer.dealer_brand.dealer_id | 153 | 0.0 | 60 | 1 | 60 | 1 | no empty values | none |
| dealer.dealer_brand.brand_id | 153 | 0.0 | 12 | 1 | 12 | 3 | no empty values | none |
| dealer.dealer_brand.start_date | 153 | 0.0 | 33 | 2021-01-01 | 2024-10-16 | 2021-01-01 | no empty values | none |
| dealer.sale.sale_id | 30000 | 0.0 | 30000 | 1 | 30000 | 1 | unique, no empty values | none |
| dealer.sale.vehicle_id | 30000 | 0.0 | 30000 | 1 | 30000 | 1 | unique: each car is sold once as new | none |
| dealer.sale.dealer_id | 30000 | 0.0 | 60 | 1 | 60 | 30 | no empty values | none |
| dealer.sale.stock_date | 30000 | 0.0 | 1919 | 2020-05-04 | 2025-12-20 | 2023-11-29 | starts before the first sale; DQ03 returns 0 bad dates | none |
| dealer.sale.sale_date | 30000 | 0.0 | 1826 | 2021-01-01 | 2025-12-31 | 2021-09-02 | no empty values | none |
| dealer.sale.list_price_eur | 30000 | 0.0 | 4753 | 17790.00 | 71570.00 | 40560.00 | no empty values | none |
| dealer.sale.discount_eur | 30000 | 0.0 | 726 | 0.00 | 9200.00 | 0.00 | no empty values | none |
| dealer.sale.sale_price_eur | 30000 | 0.0 | 4606 | 15600.00 | 68300.00 | 39550.00 | no empty values; DQ02 returns 0 | none |
| dealer.sale.dealer_cost_eur | 30000 | 0.0 | 4352 | 13260.00 | 63810.00 | 17980.00 | no empty values | none |
| insurer.quote.quote_id | 13436 | 0.0 | 13436 | 1 | 13436 | 1 | unique, no empty values | none |
| insurer.quote.vehicle_id | 13436 | 0.0 | 13436 | 4 | 30000 | 4 | no empty values | none |
| insurer.quote.quote_date | 13436 | 0.0 | 1824 | 2021-01-01 | 2025-12-31 | 2021-06-07 | no empty values | none |
| insurer.quote.full_cover_offered | 13436 | 0.0 | 2 | 0 | 1 | 1 | no empty values | none |
| insurer.quote.annual_premium_eur | 13436 | 2.8 | 1515 | 361.00 | 2267.00 | 1145.00 | 2.8% empty (372) = exactly the refused requests | keep |
| market.listing.listing_id | 9299 | 0.0 | 9299 | 1 | 9299 | 1 | 150 adverts repeated under a new id | removed in dw.vw_Listing |
| market.listing.vehicle_id | 9299 | 0.0 | 9149 | 5 | 26747 | 46 | 150 more rows than distinct cars: repeated adverts | removed in dw.vw_Listing |
| market.listing.city_id | 9299 | 0.0 | 11 | 1 | 11 | 6 | no empty values | none |
| market.listing.listed_date | 9299 | 0.0 | 1505 | 2021-07-15 | 2025-12-31 | 2025-12-26 | no empty values | none |
| market.listing.mileage_km | 9299 | 2.0 | 8231 | 500 | 6086400 | 11081 | 2.0% empty (186); 25 values 100 times too high | empty kept, >500000 blanked, DQ04/DQ05 |
| market.listing.asking_price_eur | 9299 | 0.0 | 3478 | 7820.00 | 67770.00 | 25150.00 | no empty values | none |
| market.listing.sold_date | 9299 | 6.0 | 1456 | 2021-08-15 | 2025-12-31 | 2025-08-12 | 6.0% empty (562) = not sold yet | keep |
| market.listing.sold_price_eur | 9299 | 6.0 | 3307 | 8110.00 | 62070.00 | 30470.00 | empty on the same number of rows as sold_date | keep |
| ref.brand.brand_id | 12 | 0.0 | 12 | 1 | 12 | 1 | unique, no empty values | none |
| ref.brand.brand_name | 12 | 0.0 | 12 | BMW | Volvo | BMW | no empty values | none |
| ref.brand.brand_country | 12 | 0.0 | 6 | China | United Kingdom | China | no empty values | none |
| ref.brand.owner_country | 12 | 0.0 | 4 | China | Netherlands | China | no empty values | none |
| ref.brand.exit_date | 12 | 91.7 | 1 | 2025-06-30 | 2025-06-30 | 2025-06-30 | empty for 11 of 12 brands; one brand left the market | used in the STOP rule |
| ref.brand.is_chinese_brand | 12 | 0.0 | 2 | 0 | 1 | 0 | no empty values | none |
| ref.city.city_id | 11 | 0.0 | 11 | 1 | 11 | 1 | unique, no empty values | none |
| ref.city.city_name | 11 | 0.0 | 11 | Amsterdam | Rotterdam | Amsterdam | no empty values | none |
| ref.city.country | 11 | 0.0 | 5 | France | Spain | Germany | no empty values | none |
| ref.model.model_id | 33 | 0.0 | 33 | 1 | 33 | 1 | unique, no empty values | none |
| ref.model.brand_id | 33 | 0.0 | 12 | 1 | 12 | 1 | no empty values | none |
| ref.model.model_name | 33 | 0.0 | 33 | 208 | ZS | 208 | no empty values | none |
| ref.model.body_type | 33 | 0.0 | 4 | Hatchback | Wagon | SUV | no empty values | none |
| ref.model.fuel_type | 33 | 0.0 | 4 | Diesel | Petrol | Electric | no empty values | none |
| ref.model.list_price_eur | 33 | 0.0 | 23 | 19000.00 | 59000.00 | 37000.00 | no empty values | none |
| ref.model.ev_built_in_china | 33 | 0.0 | 2 | 0 | 1 | 0 | no empty values | none |
| ref.tariff.brand_id | 5 | 0.0 | 5 | 7 | 12 | 7 | no empty values | none |
| ref.tariff.valid_from_date | 5 | 0.0 | 1 | 2024-10-30 | 2024-10-30 | 2024-10-30 | no empty values | none |
| ref.tariff.extra_duty_pct | 5 | 0.0 | 4 | 17.00 | 35.30 | 20.70 | no empty values | none |
| ref.vehicle.vehicle_id | 30000 | 0.0 | 30000 | 1 | 30000 | 1 | unique, no empty values | none |
| ref.vehicle.model_id | 30000 | 0.0 | 33 | 1 | 33 | 7 | no empty values | none |
| ref.vehicle.build_year | 30000 | 0.0 | 6 | 2020 | 2025 | 2022 | no empty values | none |
| workshop.part_order.part_order_id | 10500 | 0.0 | 10500 | 1 | 10500 | 1 | unique, no empty values | none |
| workshop.part_order.repair_id | 10500 | 0.0 | 10500 | 3 | 16266 | 3 | no empty values | none |
| workshop.part_order.part_category | 10500 | 0.0 | 4 | Body | Mechanical | Mechanical | no empty values | none |
| workshop.part_order.order_date | 10500 | 0.0 | 1665 | 2021-01-17 | 2025-12-31 | 2024-09-08 | no empty values | none |
| workshop.part_order.received_date | 10500 | 1.0 | 1655 | 2021-01-30 | 2025-12-31 | 2025-02-14 | 1.0% empty (104) = not received | excluded from average wait |
| workshop.part_order.part_cost_eur | 10500 | 0.0 | 9541 | 11.76 | 4679.77 | 99.65 | no empty values | none |
| workshop.repair.repair_id | 16266 | 0.0 | 16266 | 1 | 16266 | 1 | unique, no empty values | none |
| workshop.repair.vehicle_id | 16266 | 0.0 | 11659 | 2 | 29709 | 978 | no empty values | none |
| workshop.repair.workshop_id | 16266 | 0.0 | 33 | 1 | 33 | 6 | no empty values | none |
| workshop.repair.opened_date | 16266 | 0.0 | 1726 | 2021-01-17 | 2025-12-31 | 2024-09-08 | no empty values | none |
| workshop.repair.closed_date | 16266 | 0.8 | 1709 | 2021-01-21 | 2025-12-31 | 2025-08-03 | 0.8% empty (126); 40 rows close before opening | 40 blanked in dw.vw_Repair, DQ06 |
| workshop.repair.repair_type | 16266 | 0.0 | 4 | Body | Mechanical | Maintenance | no empty values | none |
| workshop.repair.labour_cost_eur | 16266 | 0.0 | 13156 | 16.29 | 2130.52 | 102.55 | no empty values | none |
| workshop.repair.is_warranty | 16266 | 0.0 | 2 | 0 | 1 | 1 | no empty values | none |
| workshop.workshop.workshop_id | 33 | 0.0 | 33 | 1 | 33 | 1 | unique, no empty values | none |
| workshop.workshop.workshop_name | 33 | 0.0 | 33 | Workshop 01 | Workshop 33 | Workshop 01 | no empty values | none |
| workshop.workshop.city_id | 33 | 0.0 | 11 | 1 | 11 | 1 | no empty values | none |

## Notes
- `profile_duplicates.sql`: 150 repeated adverts.
- Empty-value counts in brackets and the refusal match were checked against the CSV files.
