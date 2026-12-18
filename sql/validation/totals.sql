SELECT LineType,
MIN(SignedAmountUSD) AS MinSigned,
MAX(SignedAmountUSD) AS MaxSigned,
SUM(SignedAmountUSD) AS TotalUSD
FROM Fact.vw_PL_Report_Signed
GROUP BY LineType;

SELECT SUM(SignedAmountUSD) AS NetIncomeUSD FROM Fact.vw_PL_Report_Signed;