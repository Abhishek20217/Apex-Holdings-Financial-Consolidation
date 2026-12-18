TRUNCATE TABLE Dim.Dim_Map_COA;

INSERT INTO Dim.Dim_Map_COA (SourceSystem, SourceCode, SourceDescription, ParentCode, ParentName)
VALUES
('Europa', 'REV-01', NULL, 1000, 'Global Revenue'),
('Europa', 'EXP-OFFICE', NULL, 3100, 'Office Supplies'),
('Europa', 'EXP-TRAVEL', NULL, 3200, 'Travel & Ent'),
('Europa', 'EXP-IT', NULL, 4000, 'IT Infrastructure'),
('Mumbai', '999', 'Monthly Sales Aggregation', 1000, 'Global Revenue'),
('Mumbai', '501', 'Office Tea/Snacks', 3100, 'Office Supplies'),
('Mumbai', '502', 'Office Tea/Snacks', 3100, 'Office Supplies'),
('Mumbai', '503', 'Office Tea/Snacks', 3100, 'Office Supplies'),
('Mumbai', '501', 'Local Train Passes', 3200, 'Travel & Ent'),
('Mumbai', '502', 'Local Train Passes', 3200, 'Travel & Ent'),
('Mumbai', '503', 'Local Train Passes', 3200, 'Travel & Ent'),
('Mumbai', '501', 'Server Maint', 4000, 'IT Infrastructure'),
('Mumbai', '502', 'Server Maint', 4000, 'IT Infrastructure'),
('Mumbai', '503', 'Server Maint', 4000, 'IT Infrastructure');



SELECT SourceSystem, COUNT(*) AS MapRows
FROM Dim.Dim_Map_COA
GROUP BY SourceSystem;