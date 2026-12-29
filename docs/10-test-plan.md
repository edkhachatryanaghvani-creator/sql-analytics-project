# Test plan
1. CI builds the SQL project.
2. CI loads the data into SQL Server 2022, creates the views, runs every query and data-quality check.
3. CI installs tSQLt on its temporary server and runs the unit tests (`tests/unit/test_mart.sql`): holding cost, advert de-duplication, mileage and date cleaning.
4. Reconciliation: rows loaded equal CSV rows (see `05-data-profiling-report.md`).

## Results
2026-12-29, SQL Server 2025 Express: load, views and `setup/03_check.sql` ran without errors. DQ01-DQ03 and DQ07 returned 0 rows; DQ04 186, DQ05 25, DQ06 40 (known, handled).
CI (GitHub Actions, SQL Server 2022 container): build, data load, queries, DQ checks and 5 of 5 tSQLt unit tests passed. tSQLt has not been installed on SQL Server Express.
