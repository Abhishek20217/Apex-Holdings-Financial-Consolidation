-- 1) Rows with no exchange rate (must be 0)
SELECT COUNT(*) AS NoRateRows
FROM Fact.Fact_GeneralLedger
WHERE Company <> 'Parent' AND AmountUSD IS NULL;

-- 2) LineType disagrees with the chart of accounts (must be 0)
SELECT COUNT(*) AS TypeMismatch
FROM Fact.Fact_GeneralLedger f
JOIN Dim.Dim_ChartOfAccounts c ON c.AccountCode = f.ParentAcctCode
WHERE f.LineType <> c.Type;

-- 3) Rows that used an earlier day's rate (weekend and holiday dates)
SELECT Company, PostingDate, RateDateUsed, LocalCurrency, AmountLocal, AmountUSD
FROM Fact.Fact_GeneralLedger
WHERE Company <> 'Parent' AND RateDateUsed <> PostingDate
ORDER BY PostingDate;