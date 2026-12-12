# Insurance Data Projects

Practice projects in **MS Excel, SQL and Power BI** using insurance operations data.

**Live portfolio:** `https://YOUR-GITHUB-USERNAME.github.io/insurance-data-projects/` (replace after deployment)

| # | Project | Tools | What it shows |
|---|---------|-------|---------------|
| 1 | [Daily MIS Tracker](01-excel-mis-tracker/) | MS Excel | SLA and TAT tracking for 100 work cases, pivot table, slicer |
| 2 | [Policy & Premium Analysis](02-sql-policy-analysis/) | SQL | 3-table insurance database, 8 business questions |
| 3 | [Insurance Claims Dashboard](03-powerbi-claims-dashboard/) | Power BI, Power Query, DAX | 1,000 claims: approval rate, settlement days, regional payout |

## Key findings

- **Claims:** 62.2% of claims are settled. Motor claims settle fastest (9.1 days) and Life claims slowest (29.0 days). Home claims have the highest rejection rate (27.5%).
- **Policies:** Life brings the most premium from only 2 policies. 4 renewals are due in January 2027. Both unpaid policies have lapsed.
- **Operations:** the MIS tracker flags every case that breaches its SLA and compares SLA performance across team members.

## Skills used

MS Excel (XLOOKUP, NETWORKDAYS, COUNTIFS, Pivot Tables, Slicers, Data Validation, Conditional Formatting) · SQL (JOINs, GROUP BY, HAVING, Subqueries) · Power BI (Power Query, DAX measures, Date table, Data modeling) · HTML

## Folder structure

```
insurance-data-projects/
├── index.html                      live portfolio page (GitHub Pages)
├── web/claims-data.js              data for the web dashboard
├── 01-excel-mis-tracker/           Daily_MIS_Tracker.xlsx + chart images
├── 02-sql-policy-analysis/         .sql files, insurance.db, query results
├── 03-powerbi-claims-dashboard/    Claims data, Power Query, DAX, theme
└── scripts/                        scripts that rebuild every file
```

## About the data

All data is **synthetic** (made up for practice) and follows realistic insurance rules. No real customer data is used.

## Rebuild the files (optional)

Requires Python 3 with `openpyxl` and `pandas`, plus Microsoft Excel on Windows for the pivot sheet.

```
python scripts/build_excel_mis_tracker.py
powershell -ExecutionPolicy Bypass -File scripts/add_pivot.ps1
python scripts/build_sql_results.py
python scripts/build_claims_data.py
```

## Contact

[Your Name] · [LinkedIn URL] · [Email]
