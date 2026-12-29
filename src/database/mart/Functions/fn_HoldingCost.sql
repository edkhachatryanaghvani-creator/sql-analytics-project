-- Cost of money frozen in a car on the lot. 8% a year is an assumption.
CREATE FUNCTION mart.fn_HoldingCost (@cost decimal(12,2), @days int)
RETURNS decimal(12,2) AS
BEGIN
    RETURN CAST(@cost * 0.08 * @days / 365.0 AS decimal(12,2));
END;
