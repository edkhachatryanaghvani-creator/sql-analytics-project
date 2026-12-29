-- Run once after 02_create_views.sql
USE AutoMarket;
GO
CREATE ROLE dw_reader;
GO
CREATE ROLE mart_reader;
GO
CREATE ROLE dq_runner;
GO
GRANT SELECT ON SCHEMA::dw TO dw_reader;
GO
GRANT SELECT ON SCHEMA::mart TO mart_reader;
GO
GRANT EXECUTE ON SCHEMA::mart TO mart_reader;
GO
GRANT SELECT ON SCHEMA::dq TO dq_runner;
GO
