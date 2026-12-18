CREATE TABLE Dim.Dim_ChartOfAccounts (
AccountCode INT,
AccountName VARCHAR(100),
Type VARCHAR(20),
Parent VARCHAR(50)
);

CREATE TABLE Dim.Dim_Map_COA (
SourceSystem VARCHAR(20),
SourceCode VARCHAR(50),
SourceDescription VARCHAR(100),
ParentCode INT,
ParentName VARCHAR(100)
);

CREATE TABLE Dim.Dim_CurrencyRates (
RateDate DATE,
BaseCurrency CHAR(3),
TargetCurrency CHAR(3),
RateValue FLOAT
);