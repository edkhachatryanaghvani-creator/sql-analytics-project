# Metric definitions
| Metric | Definition | Formula (SQL) | Grain | Filters | Owner |
|---|---|---|---|---|---|
| Gross profit | Price minus dealer cost | `sale_price_eur - dealer_cost_eur` | sale | - | Finance |
| Gross margin | Share of revenue kept | `SUM(gross_profit_eur)/SUM(sale_price_eur)` | group | - | Finance |
| Price kept | Used asking price against new price | `AVG(asking_price_eur/sale_price_eur)` | age year, group | de-duplicated adverts | Sales |
| Days in stock | Arrival to sale | `DATEDIFF(day, stock_date, sale_date)` | sale | - | Sales |
| Part wait | Order to receipt | `DATEDIFF(day, order_date, received_date)` | part order | received only | Service |
| Refusal rate | Requests without full cover | `AVG(1.0-full_cover_offered)` | brand | - | Finance |
| Holding cost | Money frozen in stock, 8%/year (assumption) | `cost*0.08*days/365` | sale | - | Finance |
| Net profit | Gross profit minus holding cost | `gross_profit_eur - fn_HoldingCost(..)` | sale | - | Finance |
| Decision | STOP: brand left. CAUTION: year-2 price kept < 0.76, or part wait > 10 days, or refusal > 15%. Else OK | `mart.vw_BrandScorecard` | brand | - | Dealer owner |

The thresholds are assumptions chosen for this project. A real dealer should set their own and see how the decisions change.
