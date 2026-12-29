# Data quality rules
| Rule | Table.Column | Type | Rule | Threshold | If it fails |
|---|---|---|---|---|---|
| DQ01 | dealer.sale.vehicle_id | referential | car exists | 0 rows | stop |
| DQ02 | dealer.sale.sale_price_eur | validity | price and cost > 0 | 0 rows | stop |
| DQ03 | dealer.sale.sale_date | consistency | not before stock_date | 0 rows | stop |
| DQ04 | market.listing.mileage_km | completeness | not empty | <5% | report; leave empty |
| DQ05 | market.listing.mileage_km | validity | <= 500000 | <1% | blank in dw |
| DQ06 | workshop.repair.closed_date | consistency | not before opened_date | <1% | blank in dw |
| DQ07 | dw.vw_Listing.mileage_km | validity | clean view has no impossible values | 0 rows | stop |

Also handled: repeated adverts with a new `listing_id` are removed in `dw.vw_Listing`.
