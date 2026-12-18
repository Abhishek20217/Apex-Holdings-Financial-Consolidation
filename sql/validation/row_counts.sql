EXEC Fact.usp_Consolidate_All;

SELECT 'Parent' AS Company,
(SELECT COUNT(*) FROM Staging_Parent.Parent_JournalEntries) AS SourceRows,
(SELECT COUNT(*) FROM Fact.Fact_GeneralLedger WHERE Company = 'Parent') AS FactRows
UNION ALL
SELECT 'Europa',
(SELECT COUNT(*) FROM Staging_Europa.Europa_ExpenseLedger) + (SELECT COUNT(*) FROM Staging_Europa.Europa_SalesLedger),
(SELECT COUNT(*) FROM Fact.Fact_GeneralLedger WHERE Company = 'Europa')
UNION ALL
SELECT 'Mumbai',
(SELECT COUNT(*) FROM Staging_Mumbai.Mumbai_TransactionDump),
(SELECT COUNT(*) FROM Fact.Fact_GeneralLedger WHERE Company = 'Mumbai');