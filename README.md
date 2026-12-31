# BrightMart Sales Analysis

Analyses of 

![Power BI dashboard](images/dashboard-powerbi.png)

## Business question
Which categories, regions, and customers drive revenue, are targets being met, and what actions can improve performance?

## Tools
Excel (Power Query, PivotTables, dashboard), SQL Server (SSMS), Power BI (DAX).

## Key findings
1. Electronics contributes 74.07% of Net Revenue but has a 15.28% return rate, which means revenue is highly dependent on one category with higher returns.
2. West leads regional revenue with $121,347.45 (32.2%), which means West is the strongest revenue contributor and a key region to maintain.
3. 4 out of 10 months missed sales targets, with October achieving only 45.97%, which means sales performance is inconsistent and needs improvement.

## Recommendation
Reduce the Electronics return rate from 15.28% to below 12% within six months through improved product quality checks and return monitoring.
Responsible team: Sales and Operations teams, with the Quality Control team monitoring return rates and corrective actions

## Data quality
- 6 blank rows removed: Prevented incomplete records from affecting analysis.
- 15 duplicate orders removed: Prevented double-counting of orders and revenue.
- 12 orders with zero or negative quantities: Excluded to avoid inaccurate sales calculations.
- 5 unknown products: Limited accurate product-level revenue and performance analysis.
- 8 unknown customers: Reduced customer-level sales visibility.
- $6,190 Unknown region revenue (1.6%): Affected regional revenue comparisons.
- Inconsistent dates, discount scales, IDs, channel and status formats: Corrected to ensure accurate date-based, discount, customer, product and sales analysis.

## Repository contents
- `data/` raw workbook, the SQL script that builds the database, and CSV exports
- `excel/` cleaned workbook with pivots and the Excel dashboard
- `sql/` queries from basic SELECT to window functions
- `powerbi/` the report, a PDF export, and the DAX measures
- `images/` dashboard screenshots

## How to reproduce
1. Run `data/BrightMart_SQLServer.sql` in SQL Server Management Studio to create the database.
2. Open `powerbi/BrightMart_Analysis.pbix` and point the data source to your server.

## About the data
The data is synthetic and was created for training purposes. It contains no real customers.
