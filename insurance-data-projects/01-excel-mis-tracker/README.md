# Project 1: Daily MIS Tracker (Excel)

An Excel MIS report that tracks 100 insurance work cases (New Business, Endorsement, Renewal, Claim) against SLA rules and shows which cases breached their SLA.

**File:** [Daily_MIS_Tracker.xlsx](Daily_MIS_Tracker.xlsx)

![Cases vs SLA breaches by process](images/summary_chart.png)

## Sheets

| Sheet | What it contains |
|-------|------------------|
| Summary | Key numbers (total, open, pending, breached, SLA met %, average TAT), tables by process and team member, column chart |
| Pivot | Pivot table and pivot chart of SLA result by team member, with a Process slicer |
| Master | SLA days for each process, team list, status list (edit here and everything updates) |
| Data | 100 cases in an Excel Table with dropdowns, formulas and colour highlights |

## Formulas used

| Column | Formula | Purpose |
|--------|---------|---------|
| TAT (days) | `=IF(F2="",NETWORKDAYS(B2,TODAY())-1,NETWORKDAYS(B2,F2)-1)` | Working days taken; open cases count up to today |
| SLA (days) | `=XLOOKUP(C2,Master!$A$2:$A$5,Master!$B$2:$B$5)` | Looks up the SLA for the process |
| SLA Result | `=IF(G2<=H2,"Within SLA","Breached")` | Marks each case |
| SLA Met % | `=1-(Breached/Total)` | Overall SLA performance |
| By process | `=COUNTIFS(Data!C:C,D5,Data!I:I,"Breached")` | Breaches per process |

## Features

- Dropdown lists (Data Validation) for Process, Assigned To and Status
- Conditional formatting: red = Breached, green = Within SLA, amber TAT = open case already overdue
- Pivot table, pivot chart and slicer for quick filtering

![SLA result by team member](images/pivot_chart.png)

## Findings (snapshot of 12 Dec 2026)

- Endorsements have the most cases (32) and the most breaches (20); their 2-day SLA is the tightest.
- Karan Singh has the most cases (30) and the lowest SLA met % (30%), so work could be rebalanced.
- Open and pending cases cause most breaches because their TAT keeps growing every day.

TAT uses `TODAY()`, so numbers change each day you open the file. That is how a live MIS report behaves.
