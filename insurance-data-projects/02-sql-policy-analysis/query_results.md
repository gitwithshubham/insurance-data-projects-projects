# Query Results

Output of every query in `analysis_queries.sql`, run on `insurance.db` (SQLite).

## Q1. Which policies are active right now?

```sql
SELECT * FROM policies WHERE status = 'Active';
```

| policy_id | customer_id | product | premium | start_date | end_date | status |
| --- | --- | --- | --- | --- | --- | --- |
| 101 | 1 | Health | 12000 | 2026-01-15 | 2027-01-14 | Active |
| 102 | 1 | Motor | 8500 | 2026-03-01 | 2027-02-28 | Active |
| 103 | 2 | Health | 9500 | 2026-02-10 | 2027-02-09 | Active |
| 104 | 3 | Life | 25000 | 2026-01-20 | 2027-01-19 | Active |
| 106 | 5 | Health | 15000 | 2026-01-05 | 2027-01-04 | Active |
| 107 | 5 | Life | 30000 | 2026-04-01 | 2027-03-31 | Active |
| 108 | 6 | Motor | 7000 | 2026-01-25 | 2027-01-24 | Active |
| 110 | 8 | Motor | 6500 | 2026-06-10 | 2027-06-09 | Active |

**Insight:** 8 of 10 policies are active; 2 have lapsed.

## Q2. How much premium does each product bring in?

```sql
SELECT product, COUNT(*) AS total_policies, SUM(premium) AS total_premium
FROM policies
GROUP BY product
ORDER BY total_premium DESC;
```

| product | total_policies | total_premium |
| --- | --- | --- |
| Life | 2 | 55000 |
| Health | 4 | 47500 |
| Motor | 3 | 22000 |
| Home | 1 | 6000 |

**Insight:** Life brings the most premium (55,000) from only 2 policies.

## Q3. Show each customer with their policies.

```sql
SELECT c.customer_name, c.city, p.policy_id, p.product, p.premium
FROM customers c
JOIN policies p ON c.customer_id = p.customer_id
ORDER BY c.customer_name;
```

| customer_name | city | policy_id | product | premium |
| --- | --- | --- | --- | --- |
| Aarav Mehta | Delhi | 101 | Health | 12000 |
| Aarav Mehta | Delhi | 102 | Motor | 8500 |
| Imran Khan | Delhi | 106 | Health | 15000 |
| Imran Khan | Delhi | 107 | Life | 30000 |
| Kavita Joshi | Bhopal | 110 | Motor | 6500 |
| Neha Yadav | Patna | 108 | Motor | 7000 |
| Pooja Singh | Jaipur | 105 | Home | 6000 |
| Rahul Verma | Lucknow | 104 | Life | 25000 |
| Sneha Gupta | Noida | 103 | Health | 9500 |
| Vikram Rao | Pune | 109 | Health | 11000 |

**Insight:** one view of customer + policy data for the servicing team.

## Q4. Which active policies are due for renewal in January 2027?

```sql
SELECT c.customer_name, p.policy_id, p.product, p.end_date
FROM policies p
JOIN customers c ON p.customer_id = c.customer_id
WHERE p.end_date BETWEEN '2027-01-01' AND '2027-01-31'
  AND p.status = 'Active'
ORDER BY p.end_date;
```

| customer_name | policy_id | product | end_date |
| --- | --- | --- | --- |
| Imran Khan | 106 | Health | 2027-01-04 |
| Aarav Mehta | 101 | Health | 2027-01-14 |
| Rahul Verma | 104 | Life | 2027-01-19 |
| Neha Yadav | 108 | Motor | 2027-01-24 |

**Insight:** 4 renewals are due in January; send reminders in December.

## Q5. Which premiums were paid late?

```sql
SELECT p.policy_id, c.customer_name, pay.due_date, pay.paid_date
FROM payments pay
JOIN policies p  ON pay.policy_id = p.policy_id
JOIN customers c ON p.customer_id = c.customer_id
WHERE pay.paid_date > pay.due_date;
```

| policy_id | customer_name | due_date | paid_date |
| --- | --- | --- | --- |
| 102 | Aarav Mehta | 2026-03-01 | 2026-03-05 |
| 104 | Rahul Verma | 2026-01-20 | 2026-01-30 |
| 107 | Imran Khan | 2026-04-01 | 2026-04-12 |

**Insight:** 3 of 8 paid premiums came in late.

## Q6. Which premiums are still unpaid?

```sql
SELECT p.policy_id, c.customer_name, pay.amount
FROM payments pay
JOIN policies p  ON pay.policy_id = p.policy_id
JOIN customers c ON p.customer_id = c.customer_id
WHERE pay.paid_date IS NULL;
```

| policy_id | customer_name | amount |
| --- | --- | --- |
| 105 | Pooja Singh | 6000 |
| 109 | Vikram Rao | 11000 |

**Insight:** both unpaid policies are the 2 lapsed ones (17,000 premium lost).

## Q7. Which customers hold more than one policy?

```sql
SELECT c.customer_name, COUNT(p.policy_id) AS policy_count
FROM customers c
JOIN policies p ON c.customer_id = p.customer_id
GROUP BY c.customer_name
HAVING COUNT(p.policy_id) > 1;
```

| customer_name | policy_count |
| --- | --- |
| Aarav Mehta | 2 |
| Imran Khan | 2 |

**Insight:** 2 customers hold multiple policies; good targets for loyalty offers.

## Q8. Which policies have a premium above the average? (subquery)

```sql
SELECT policy_id, product, premium
FROM policies
WHERE premium > (SELECT AVG(premium) FROM policies);
```

| policy_id | product | premium |
| --- | --- | --- |
| 104 | Life | 25000 |
| 106 | Health | 15000 |
| 107 | Life | 30000 |

**Insight:** average premium is 13,050; 3 high-value policies need priority service.
