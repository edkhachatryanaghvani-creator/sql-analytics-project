# Test plan
1. CI builds the SQL project.
2. CI loads the data into SQL Server 2022, creates the views, runs every query and data-quality check.
3. tSQLt unit tests (`tests/unit/test_mart.sql`) are run by hand: holding cost, advert de-duplication, mileage cleaning.
4. Reconciliation: rows loaded equal CSV rows (see `05-data-profiling-report.md`).

## Results
2026-12-29, SQL Server 2025 Express: load, views and `setup/03_check.sql` ran without errors. DQ01-DQ03 and DQ07 returned 0 rows; DQ04 186, DQ05 25, DQ06 40 (known, handled). tSQLt unit tests have not been run.
CI (GitHub Actions, SQL Server 2022 container): build and data load passed.
