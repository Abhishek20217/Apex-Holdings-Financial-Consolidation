SELECT 'Europa' AS SourceSystem, GL_Code AS SourceCode, CAST(NULL AS VARCHAR(100)) AS Line_Item, COUNT(*) AS Cnt
FROM Staging_Europa.Europa_ExpenseLedger GROUP BY GL_Code
UNION ALL
SELECT 'Europa', GL_Code, NULL, COUNT(*) FROM Staging_Europa.Europa_SalesLedger GROUP BY GL_Code
UNION ALL
SELECT 'Mumbai', CAST(Account_Num AS VARCHAR(50)), Line_Item, COUNT(*)
FROM Staging_Mumbai.Mumbai_TransactionDump GROUP BY Account_Num, Line_Item
ORDER BY 1, 2, 3;