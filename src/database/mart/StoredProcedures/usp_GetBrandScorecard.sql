CREATE PROCEDURE mart.usp_GetBrandScorecard @decision nvarchar(10) = NULL AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM mart.vw_BrandScorecard
    WHERE @decision IS NULL OR decision = @decision
    ORDER BY avg_net_profit_eur DESC;
END;
