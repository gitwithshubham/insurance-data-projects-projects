# Project 3: Insurance Claims Dashboard (Power BI)

A one-page Power BI dashboard for 1,000 insurance claims (Jan–Nov 2026): claim volume, approval rate, settlement speed and payout by region, with slicers for region and policy type.

An interactive web version with the same data is on the [live portfolio page](../index.html).

<!-- After building in Power BI, save a screenshot as images/powerbi_dashboard.png and remove this comment:
![Power BI dashboard](images/powerbi_dashboard.png) -->

## Files

| File | What it is |
|------|------------|
| [Claims_Data.xlsx](Claims_Data.xlsx) | 1,000 claims in an Excel table named `ClaimsTable` (load this into Power BI) |
| [Claims_Data.csv](Claims_Data.csv) | Same data as CSV |
| [power_query.m](power_query.m) | Power Query code: loads data, sets types, adds `Settlement_Days` |
| [measures.dax](measures.dax) | All DAX measures plus the Calendar (date) table |
| [theme.json](theme.json) | Colour theme for the report |
| [findings.txt](findings.txt) | Numbers the dashboard should show (use to check your work) |
| Insurance_Claims_Dashboard.pbix | Add after building (see below) |

## Data columns

| Column | Meaning |
|--------|---------|
| Claim_ID | Unique claim number |
| Policy_Type | Health, Motor, Home, Life |
| Region | North, South, East, West |
| Claim_Date | Date the claim was filed |
| Claim_Amount | Amount claimed (Rs) |
| Status | Settled, Pending, Rejected |
| Settlement_Date | Date paid (blank if not settled) |
| Approved_Amount | Amount paid (Rs), 0 if not settled |

## Build it in Power BI Desktop (about 45 minutes)

1. Install **Power BI Desktop** (free) from the Microsoft Store.
2. **Load data:** Home → Get data → Excel workbook → `Claims_Data.xlsx` → tick `ClaimsTable` → Transform Data.
   Or use Blank Query → Advanced Editor → paste `power_query.m` (change the file path first).
3. In Power Query, rename the query to **Claims**, check the column types, and add the `Settlement_Days` custom column (see `power_query.m`). Click Close & Apply.
4. **Measures:** create each measure from `measures.dax` with Home → New measure. Format Approval Rate as %.
5. **Date table:** Modeling → New table → `Calendar = ...` from `measures.dax`, add Month and MonthNo columns, sort Month by MonthNo, and link `Calendar[Date]` to `Claims[Claim_Date]` in Model view.
6. **Theme:** View → Themes → Browse for themes → `theme.json`.
7. **Visuals:**

| Visual | Fields |
|--------|--------|
| 4 Cards | Total Claims, Total Claim Amount, Approval Rate, Avg Settlement Days |
| Stacked bar chart | Y: Policy_Type, X: Total Claims, Legend: Status |
| Line chart | X: Calendar[Month], Y: Total Claims |
| Bar chart | Y: Policy_Type, X: Avg Settlement Days |
| Bar chart | Y: Region, X: Total Approved Amount |
| 2 Slicers | Region, Policy_Type |

8. Add the title **Insurance Claims Dashboard – 2026**, align the visuals, and save as `Insurance_Claims_Dashboard.pbix` in this folder.
9. File → Export → PDF, and save a screenshot as `images/powerbi_dashboard.png`.

## Check your numbers

With no filters, the cards should show: **1,000 claims · Rs 12.58 Cr claimed · 62.2% approval rate · 14.2 avg settlement days**.

## Key findings

- 62.2% of claims are settled and 191 (19.1%) are still pending.
- Motor claims settle fastest (9.1 days); Life claims take longest (29.0 days) and are the largest (avg Rs 3.2 lakh).
- Home claims have the highest rejection rate (27.5%), so document checks for Home claims need attention.
- North receives the largest approved payout: Rs 2.22 crore of Rs 6.31 crore.
