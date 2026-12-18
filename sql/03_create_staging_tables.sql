CREATE TABLE Staging_Parent.Parent_JournalEntries (
JournalID VARCHAR(50),
PostingDate DATE,
AccountCode INT,
AmountUSD FLOAT,
Description VARCHAR(100)
);

CREATE TABLE Staging_Europa.Europa_ExpenseLedger (
Exp_ID VARCHAR(50),
Txn_Date DATE,
Vendor VARCHAR(100),
GL_Code VARCHAR(20),
Amount_EUR FLOAT
);

CREATE TABLE Staging_Europa.Europa_SalesLedger (
Inv_ID VARCHAR(50),
Txn_Date DATE,
Cust_Name VARCHAR(100),
GL_Code VARCHAR(20),
Amount_EUR FLOAT
);

CREATE TABLE Staging_Mumbai.Mumbai_TransactionDump (
BatchID VARCHAR(20),
Date DATE,
Account_Num INT,
Line_Item VARCHAR(100),
Credit FLOAT,
Debit FLOAT
);