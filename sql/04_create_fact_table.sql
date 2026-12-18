CREATE TABLE Fact.Fact_GeneralLedger (
JournalID VARCHAR(50),
PostingDate DATE,
Company VARCHAR(20),
ParentAcctCode INT,
ParentAcctName VARCHAR(100),
HierarchyParent VARCHAR(50),
AmountLocal FLOAT,
LocalCurrency CHAR(3),
AmountUSD FLOAT,
LineType VARCHAR(20),
RateDateUsed DATE
);