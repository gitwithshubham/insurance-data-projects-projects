# Project 2: Policy & Premium Analysis (SQL)

A small insurance database with 3 related tables, used to answer 8 business questions that an insurance operations team asks every week.

## Files

| File | What it is |
|------|------------|
| [schema_and_data.sql](schema_and_data.sql) | Creates the tables and inserts sample data |
| [analysis_queries.sql](analysis_queries.sql) | The 8 queries, each with a business insight |
| [query_results.md](query_results.md) | Output of every query |
| [insurance.db](insurance.db) | Ready-made SQLite database (open in DB Browser for SQLite) |

## Database design

```
customers (customer_id PK, customer_name, city, age)
    │ 1
    │
    ▼ many
policies  (policy_id PK, customer_id FK, product, premium, start_date, end_date, status)
    │ 1
    │
    ▼ many
payments  (payment_id PK, policy_id FK, due_date, paid_date, amount)
```

## Business questions answered

| # | Question | SQL skill |
|---|----------|-----------|
| Q1 | Which policies are active? | WHERE |
| Q2 | How much premium does each product bring in? | GROUP BY, SUM, ORDER BY |
| Q3 | Customer and policy details together | INNER JOIN |
| Q4 | Which policies renew in January 2027? | JOIN, BETWEEN |
| Q5 | Which premiums were paid late? | 3-table JOIN, date comparison |
| Q6 | Which premiums are unpaid? | IS NULL |
| Q7 | Which customers hold more than one policy? | GROUP BY, HAVING |
| Q8 | Which policies are above average premium? | Subquery |

## Key findings

- Life brings the most premium (Rs 55,000) from only 2 policies.
- 4 policies renew in January 2027, so renewal reminders should go out in December.
- 3 of 8 paid premiums were late, and both unpaid policies have lapsed (Rs 17,000 premium lost).
- 2 customers hold more than one policy; they are good targets for loyalty offers.

## How to run

1. Open [sqliteonline.com](https://sqliteonline.com) (no install needed).
2. Paste and run `schema_and_data.sql`.
3. Run each query from `analysis_queries.sql` one at a time.

The scripts also work in MySQL.
