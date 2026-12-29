# Data dictionary
| Table | Column | Type | Nullable | Key | Business definition | Example |
|---|---|---|---|---|---|---|
| dealer.dealer | dealer_id | int | no | PK | Dealer key | 1 |
| dealer.dealer | dealer_name | nvarchar(100) | yes |  | Dealer | Dealer 001 |
| dealer.dealer | city_id | int | yes | FK ref.city | City key | 11 |
| dealer.dealer_brand | dealer_id | int | no | PK, FK dealer.dealer | Dealer key | 1 |
| dealer.dealer_brand | brand_id | int | no | PK, FK ref.brand | Brand key | 4 |
| dealer.dealer_brand | start_date | date | yes |  | Dealer started selling the brand | 2021-01-01 |
| dealer.sale | sale_id | int | no | PK | Sale key | 1 |
| dealer.sale | vehicle_id | int | yes | FK ref.vehicle | One physical car | 1 |
| dealer.sale | dealer_id | int | yes | FK dealer.dealer | Dealer key | 28 |
| dealer.sale | stock_date | date | yes |  | Car arrived | 2020-09-14 |
| dealer.sale | sale_date | date | yes |  | Car sold | 2021-01-01 |
| dealer.sale | list_price_eur | decimal(12,2) | yes |  | List price | 26360.0 |
| dealer.sale | discount_eur | decimal(12,2) | yes |  | Discount | 890.0 |
| dealer.sale | sale_price_eur | decimal(12,2) | yes |  | Price paid | 25470.0 |
| dealer.sale | dealer_cost_eur | decimal(12,2) | yes |  | Cost to dealer | 23490.0 |
| insurer.quote | quote_id | int | no | PK | Quote key | 1 |
| insurer.quote | vehicle_id | int | yes | FK ref.vehicle | One physical car | 4 |
| insurer.quote | quote_date | date | yes |  | Request date | 2021-01-01 |
| insurer.quote | full_cover_offered | int | yes |  | 1 = full insurance offered | 1 |
| insurer.quote | annual_premium_eur | decimal(12,2) | yes |  | Yearly premium | 1198.0 |
| market.listing | listing_id | int | no | PK | Advert key | 1 |
| market.listing | vehicle_id | int | yes | FK ref.vehicle | One physical car | 202 |
| market.listing | city_id | int | yes | FK ref.city | City key | 8 |
| market.listing | listed_date | date | yes |  | Advert date | 2021-07-15 |
| market.listing | mileage_km | int | yes |  | Mileage | 6491.0 |
| market.listing | asking_price_eur | decimal(12,2) | yes |  | Asked price | 48400.0 |
| market.listing | sold_date | date | yes |  | Date sold used | 2021-08-15 |
| market.listing | sold_price_eur | decimal(12,2) | yes |  | Price sold used | 44420.0 |
| ref.brand | brand_id | int | no | PK | Brand key | 1 |
| ref.brand | brand_name | nvarchar(100) | yes |  | Brand | Volkswagen |
| ref.brand | brand_country | nvarchar(100) | yes |  | Country of the brand | Germany |
| ref.brand | owner_country | nvarchar(100) | yes |  | Country of the owner | Germany |
| ref.brand | exit_date | date | yes |  | Date the brand left Europe | 2025-06-30 |
| ref.brand | is_chinese_brand | int | yes |  | 1 = Chinese brand | 0 |
| ref.city | city_id | int | no | PK | City key | 1 |
| ref.city | city_name | nvarchar(100) | yes |  | City | Berlin |
| ref.city | country | nvarchar(100) | yes |  | Country | Germany |
| ref.model | model_id | int | no | PK | Model key | 1 |
| ref.model | brand_id | int | yes | FK ref.brand | Brand key | 1 |
| ref.model | model_name | nvarchar(100) | yes |  | Model | Golf |
| ref.model | body_type | nvarchar(100) | yes |  | Body | Hatchback |
| ref.model | fuel_type | nvarchar(100) | yes |  | Fuel | Petrol |
| ref.model | list_price_eur | decimal(12,2) | yes |  | List price | 29000 |
| ref.model | ev_built_in_china | int | yes |  | 1 = battery car built in China (assumption) | 0 |
| ref.tariff | brand_id | int | no | PK, FK ref.brand | Brand key | 9 |
| ref.tariff | valid_from_date | date | no | PK | Duty start | 2024-10-30 |
| ref.tariff | extra_duty_pct | decimal(5,2) | yes |  | Extra import duty, % | 17.0 |
| ref.vehicle | vehicle_id | int | no | PK | One physical car | 1 |
| ref.vehicle | model_id | int | yes | FK ref.model | Model key | 5 |
| ref.vehicle | build_year | int | yes |  | Year built | 2020 |
| workshop.part_order | part_order_id | int | no | PK | Part order key | 1 |
| workshop.part_order | repair_id | int | yes | FK workshop.repair | Repair key | 3 |
| workshop.part_order | part_category | nvarchar(100) | yes |  | Part group | Mechanical |
| workshop.part_order | order_date | date | yes |  | Ordered | 2021-04-28 |
| workshop.part_order | received_date | date | yes |  | Received | 2021-05-03 |
| workshop.part_order | part_cost_eur | decimal(12,2) | yes |  | Part cost | 476.05 |
| workshop.repair | repair_id | int | no | PK | Repair key | 1 |
| workshop.repair | vehicle_id | int | yes | FK ref.vehicle | One physical car | 2 |
| workshop.repair | workshop_id | int | yes | FK workshop.workshop | Workshop key | 1 |
| workshop.repair | opened_date | date | yes |  | Job opened | 2025-09-15 |
| workshop.repair | closed_date | date | yes |  | Job closed | 2025-09-18 |
| workshop.repair | repair_type | nvarchar(100) | yes |  | Kind of repair | Maintenance |
| workshop.repair | labour_cost_eur | decimal(12,2) | yes |  | Labour cost | 110.71 |
| workshop.repair | is_warranty | int | yes |  | 1 = under warranty | 0 |
| workshop.workshop | workshop_id | int | no | PK | Workshop key | 1 |
| workshop.workshop | workshop_name | nvarchar(100) | yes |  | Workshop | Workshop 01 |
| workshop.workshop | city_id | int | yes | FK ref.city | City key | 1 |

## Calculated columns (dw and mart)
| View | Column | Type | Business definition |
|---|---|---|---|
| dw.vw_Sale | days_in_stock | int | Arrival to sale, days |
| dw.vw_Sale | gross_profit_eur | decimal | Price minus dealer cost |
| dw.vw_Sale | sale_year | int | Year of sale |
| dw.vw_Sale | sale_month | int | Month of sale |
| dw.vw_PartOrder | wait_days | int | Order to receipt, days |
| mart.vw_ResaleValue | age_years | int | Full years from sale to advert |
| mart.vw_ResaleValue | price_kept | decimal | Asked price / new price, average |
| mart.vw_PartWait | avg_wait_days | decimal | Average part wait |
| mart.vw_InsuranceRefusal | refusal_rate | decimal | Share of requests refused |
| mart.vw_InsuranceRefusal | avg_premium_eur | decimal | Average premium when offered |
| mart.vw_TariffImpact | car_group | text | China-built EV or other |
| mart.vw_TariffImpact | period | text | Before or after 2024-10-30 |
| mart.vw_TariffImpact | gross_margin_pct | decimal | Gross profit / revenue |
| mart.vw_BrandExit | brand_group | text | Left the market, other Chinese, others |
| mart.vw_Cannibalisation | dealer_group | text | Added a Chinese brand or not |
| mart.vw_Cannibalisation | non_chinese_cars_per_dealer | decimal | Cars of other brands sold per dealer |
| mart.vw_CapitalTiedUp | avg_holding_cost_eur | decimal | Average cost of money frozen in stock |
| mart.vw_CapitalTiedUp | avg_net_profit_eur | decimal | Gross profit minus holding cost |
| mart.vw_BrandScorecard | price_kept_year2 | decimal | Price kept, cars 1 to 2 years old |
| mart.vw_BrandScorecard | avg_part_wait_days | decimal | Average part wait |
| mart.vw_BrandScorecard | decision | text | OK, CAUTION or STOP |
