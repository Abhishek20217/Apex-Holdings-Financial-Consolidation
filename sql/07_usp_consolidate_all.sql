CREATE PROC Fact.usp_Consolidate_All
AS
BEGIN

TRUNCATE TABLE Fact.Fact_GeneralLedger;

INSERT INTO Fact.Fact_GeneralLedger
(JournalID, PostingDate, Company, ParentAcctCode, ParentAcctName,
HierarchyParent, AmountLocal, LocalCurrency, AmountUSD, LineType, RateDateUsed)
SELECT
p.JournalID,
p.PostingDate,
'Parent',
c.AccountCode,
c.AccountName,
c.Parent,
p.AmountUSD,
'USD',
p.AmountUSD,
CASE WHEN c.Type = 'Revenue' THEN 'Revenue' ELSE 'Expense' END,
NULL
FROM Staging_Parent.Parent_JournalEntries p
JOIN Dim.Dim_ChartOfAccounts c ON c.AccountCode = p.AccountCode;

INSERT INTO Fact.Fact_GeneralLedger
(JournalID, PostingDate, Company, ParentAcctCode, ParentAcctName,
HierarchyParent, AmountLocal, LocalCurrency, AmountUSD, LineType, RateDateUsed)
SELECT
e.Exp_ID,
e.Txn_Date,
'Europa',
m.ParentCode,
m.ParentName,
c.Parent,
e.Amount_EUR,
'EUR',
e.Amount_EUR / r.RateValue,
'Expense',
r.RateDate
FROM Staging_Europa.Europa_ExpenseLedger e
JOIN Dim.Dim_Map_COA m ON m.SourceSystem = 'Europa' AND m.SourceCode = e.GL_Code
JOIN Dim.Dim_ChartOfAccounts c ON c.AccountCode = m.ParentCode
OUTER APPLY (
SELECT TOP 1 x.RateDate, x.RateValue
FROM Dim.Dim_CurrencyRates x
WHERE x.BaseCurrency = 'USD' AND x.TargetCurrency = 'EUR' AND x.RateDate <= e.Txn_Date
ORDER BY x.RateDate DESC
) r;

INSERT INTO Fact.Fact_GeneralLedger
(JournalID, PostingDate, Company, ParentAcctCode, ParentAcctName,
HierarchyParent, AmountLocal, LocalCurrency, AmountUSD, LineType, RateDateUsed)
SELECT
s.Inv_ID,
s.Txn_Date,
'Europa',
m.ParentCode,
m.ParentName,
c.Parent,
s.Amount_EUR,
'EUR',
s.Amount_EUR / r.RateValue,
'Revenue',
r.RateDate
FROM Staging_Europa.Europa_SalesLedger s
JOIN Dim.Dim_Map_COA m ON m.SourceSystem = 'Europa' AND m.SourceCode = s.GL_Code
JOIN Dim.Dim_ChartOfAccounts c ON c.AccountCode = m.ParentCode
OUTER APPLY (
SELECT TOP 1 x.RateDate, x.RateValue
FROM Dim.Dim_CurrencyRates x
WHERE x.BaseCurrency = 'USD' AND x.TargetCurrency = 'EUR' AND x.RateDate <= s.Txn_Date
ORDER BY x.RateDate DESC
) r;

INSERT INTO Fact.Fact_GeneralLedger
(JournalID, PostingDate, Company, ParentAcctCode, ParentAcctName,
HierarchyParent, AmountLocal, LocalCurrency, AmountUSD, LineType, RateDateUsed)
SELECT
CAST(ROW_NUMBER() OVER (ORDER BY t.Date) AS VARCHAR),
t.Date,
'Mumbai',
m.ParentCode,
m.ParentName,
c.Parent,
CASE WHEN t.Credit > 0 THEN t.Credit ELSE t.Debit END,
'INR',
CASE WHEN t.Credit > 0 THEN t.Credit ELSE t.Debit END / r.RateValue,
CASE WHEN t.Credit > 0 THEN 'Revenue' ELSE 'Expense' END,
r.RateDate
FROM Staging_Mumbai.Mumbai_TransactionDump t
JOIN Dim.Dim_Map_COA m ON m.SourceSystem = 'Mumbai'
AND m.SourceCode = CAST(t.Account_Num AS VARCHAR)
AND m.SourceDescription = t.Line_Item
JOIN Dim.Dim_ChartOfAccounts c ON c.AccountCode = m.ParentCode
OUTER APPLY (
SELECT TOP 1 x.RateDate, x.RateValue
FROM Dim.Dim_CurrencyRates x
WHERE x.BaseCurrency = 'USD' AND x.TargetCurrency = 'INR' AND x.RateDate <= t.Date
ORDER BY x.RateDate DESC
) r;

END