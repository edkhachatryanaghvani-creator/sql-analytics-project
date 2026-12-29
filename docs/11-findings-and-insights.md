# Findings
Synthetic data: every effect below was built into the generator. "Confidence" describes strength **inside this dataset only**.

| Q | Finding | Evidence | Confidence | Recommendation |
|---|---|---|---|---|
| Q01 | Chinese cars keep less of their price | year 0: 85% vs 92%; year 3: 47% vs 59% | High; only 52 Chinese adverts at age 3 | Price trade-ins and buy-back lower |
| Q02 | Parts take about twice as long | 2025: 13.5 vs 6.5 days (2021: 22.8 vs 6.6, small base) | Medium | Stock frequent parts; agree delivery times with the importer |
| Q03 | Newer Chinese brands are refused full cover far more | BYD 27%, Nova 25%, Chery 18%, Leapmotor 18%, MG 6%, others about 2% | Medium; Chery has 38 requests | Check insurability before taking a brand |
| Q04 | Margin on China-built EVs disappeared after the duty | 8.9% to -0.2%; other cars 8.1% to 8.2% | Medium; the duty effect on cost is an assumption | Renegotiate price or move to non-China-built models |
| Q05 | Cars of a brand that left lose much more value | price kept 60% vs 77% other Chinese, 85% others | Low; 22 adverts | Require parts and warranty guarantees in the contract |
| Q06 | Dealers who added a Chinese brand sell fewer other cars | 96 to 72 per dealer (-25%); others 97 to 105 (+9%) | Low to medium; the two groups were not chosen by experiment | Count lost sales before adding a brand |
| Q07 | Holding cost and slow sales widen the profit gap | net per car: BMW 3 574, Leapmotor 628 EUR | Medium | Smaller stock of slow brands; order on demand |
| Q08 | No Chinese brand passes all thresholds here | OK: 7 non-Chinese; CAUTION: MG, BYD, Chery, Leapmotor; STOP: Nova | Depends on the thresholds | Take Chinese brands only with conditions on parts, insurance and buy-back |
