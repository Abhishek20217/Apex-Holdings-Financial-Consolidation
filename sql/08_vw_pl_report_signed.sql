CREATE VIEW Fact.vw_PL_Report_Signed AS
SELECT
f.JournalID,
f.PostingDate,
LEFT(CONVERT(VARCHAR(10), f.PostingDate, 23), 7) AS YearMonth,
f.Company,
f.ParentAcctCode,
f.ParentAcctName,
f.HierarchyParent,
f.AmountLocal,
f.LocalCurrency,
f.AmountUSD,
f.LineType,
CASE
WHEN f.LineType = 'Revenue' THEN f.AmountUSD
WHEN f.LineType = 'Expense' THEN -f.AmountUSD
END AS SignedAmountUSD,
CASE
WHEN f.LineType = 'Revenue' THEN f.AmountLocal
WHEN f.LineType = 'Expense' THEN -f.AmountLocal
END AS SignedAmountLocal
FROM Fact.Fact_GeneralLedger f;