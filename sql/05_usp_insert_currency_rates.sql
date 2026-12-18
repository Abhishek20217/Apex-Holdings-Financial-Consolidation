CREATE PROC Dim.usp_InsertCurrencyRates
@SampleData NVARCHAR(MAX)
AS
BEGIN

TRUNCATE TABLE Dim.Dim_CurrencyRates;

INSERT INTO Dim.Dim_CurrencyRates(RateDate, BaseCurrency, TargetCurrency, RateValue)
SELECT
CAST(d.[key] AS DATE),
'USD',
r.[key],
CAST(r.[value] AS FLOAT)
FROM OPENJSON(@SampleData, '$.rates') AS d
CROSS APPLY OPENJSON(d.[value]) AS r
END