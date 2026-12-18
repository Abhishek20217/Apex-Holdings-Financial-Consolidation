# Apex Holdings: Automated Financial Consolidation

Multi-currency P&L consolidation on Microsoft Fabric. Fabric Data Factory pipelines load three entity ledgers and daily USD exchange rates into a Warehouse. A stored procedure maps accounts to one parent chart, converts amounts to USD and writes a single general ledger fact table. Power BI reads it through one view and shows a consolidated P&L in local currency or USD.

- Portfolio page: ADD LINK
- Fabric walkthrough video: ADD LINK
- Power BI walkthrough video: ADD LINK

## Architecture

- Source: five Azure SQL tables (parent chart of accounts, parent journal entries, Europa expense ledger, Europa sales ledger, Mumbai transaction dump)
- Pipeline `PL_ApexHolding_Ingest`: Copy activities with a pre-copy TRUNCATE, then the consolidation procedure
- Pipeline `PL_ApexHolding_Currency`: Web activity (Frankfurter API), then a stored procedure
- Warehouse `WH_ApexHolding_Abhishek`: schemas Staging_Parent, Staging_Europa, Staging_Mumbai, Dim, Fact
- Reporting: Power BI (Import mode) on `Fact.vw_PL_Report_Signed`

## Repository structure

- `sql/`: Warehouse scripts, in run order
- `sql/validation/`: reconciliation and data quality queries
- `screenshots/`: pipeline runs, Warehouse objects, validation results and dashboard
- `powerbi/`: Power BI report (Import mode)

## How it works

1. `PL_ApexHolding_Currency` loads daily USD to EUR and USD to INR rates from 2023-01-01 into `Dim.Dim_CurrencyRates` through `Dim.usp_InsertCurrencyRates` (`OPENJSON` and `CROSS APPLY`).
2. `PL_ApexHolding_Ingest` copies the five source tables into the staging schemas and `Dim.Dim_ChartOfAccounts`, then runs the consolidation procedure.
3. `Fact.usp_Consolidate_All` rebuilds `Fact.Fact_GeneralLedger` with four inserts (parent, Europa expenses, Europa sales, Mumbai).
4. `Fact.vw_PL_Report_Signed` adds `YearMonth` and signed amounts for Power BI.

## Key design decisions

- Account mapping: `Dim.Dim_Map_COA` has 14 rows. Europa maps by code. Mumbai codes 501, 502 and 503 are shared by three expense types, so they map on code plus line description.
- Currency conversion: each foreign row uses the latest rate on or before its posting date (`OUTER APPLY` with `TOP 1`), and the date used is stored in `RateDateUsed`. USD is the local amount divided by the rate. The source ledgers have no weekend or holiday rates, which is why a rate can come from an earlier day.
- Mumbai: Credit is revenue and Debit is expense.
- The fact table stores positive amounts with a `LineType`. The view signs them (revenue positive, expense negative).

## Power BI report

- Import mode on `Fact.vw_PL_Report_Signed`
- Measures: Amount, Total Revenue, Total Expense and Net Income
- A currency slicer switches the report between USD Reporting and Local Currency, with a dynamic format string for the currency symbol
- In Local Currency mode, totals across companies are blank by design, because amounts in different currencies are not added together
- Open the report: `powerbi/Apex_Holding_Finance.pbix`

## Validation

- Fact rows against source rows (Parent / Europa / Mumbai): 432 / 210 / 48
- Rows without an exchange rate: 0
- Line type against chart of accounts: 0 mismatches
- Revenue minus Expenses: $10,262,697.32 - $4,321,186.29 = $5,941,511.03
- 24 fact rows used an earlier business day's rate (weekends and holidays)
- Power BI totals match the Warehouse totals

## Screenshots

![Ingest pipeline run](screenshots/pipeline-run-source-load.png)
![Currency pipeline run](screenshots/pipeline-run-frankfurter.png)
![Account mapping](screenshots/dim-map-coa.png)
![Row counts](screenshots/row-counts-result.png)
![Totals by line type](screenshots/totals-by-line-type.png)
![Power BI, USD Reporting](screenshots/powerbi-report-usd.png)
![Power BI, Local Currency](screenshots/powerbi-report-local-currency.png)

## Tools

Microsoft Fabric, Fabric Warehouse, T-SQL, Fabric Data Factory, Azure SQL Database, Frankfurter API, Power BI Desktop, DAX
