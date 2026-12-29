-- Requires tSQLt (https://tsqlt.org). Run: EXEC tSQLt.Run 'test_mart';
EXEC tSQLt.NewTestClass 'test_mart';
GO
CREATE PROCEDURE test_mart.[test fn_HoldingCost for one full year] AS
BEGIN
    DECLARE @a decimal(12,2) = mart.fn_HoldingCost(10000, 365);
    EXEC tSQLt.AssertEquals @Expected = 800.00, @Actual = @a;
END;
GO
CREATE PROCEDURE test_mart.[test vw_Listing removes repeated adverts] AS
BEGIN
    EXEC tSQLt.FakeTable 'market.listing';
    INSERT market.listing (listing_id, vehicle_id, city_id, listed_date, mileage_km, asking_price_eur)
    VALUES (1, 10, 1, '20250101', 5000, 20000), (2, 10, 1, '20250101', 5000, 20000);
    DECLARE @a int = (SELECT COUNT(*) FROM dw.vw_Listing);
    EXEC tSQLt.AssertEquals @Expected = 1, @Actual = @a;
END;
GO
CREATE PROCEDURE test_mart.[test vw_Listing blanks impossible mileage] AS
BEGIN
    EXEC tSQLt.FakeTable 'market.listing';
    INSERT market.listing (listing_id, vehicle_id, mileage_km) VALUES (1, 10, 900000);
    DECLARE @a int = (SELECT COUNT(mileage_km) FROM dw.vw_Listing);
    EXEC tSQLt.AssertEquals @Expected = 0, @Actual = @a;
END;
GO
