-- =============================================================
-- Policy & Premium Analysis - 8 business questions
-- Run schema_and_data.sql first.
-- =============================================================

-- Q1. Which policies are active right now?
SELECT * FROM policies WHERE status = 'Active';
-- Insight: 8 of 10 policies are active; 2 have lapsed.

-- Q2. How much premium does each product bring in?
SELECT product, COUNT(*) AS total_policies, SUM(premium) AS total_premium
FROM policies
GROUP BY product
ORDER BY total_premium DESC;
-- Insight: Life brings the most premium (55,000) from only 2 policies.

-- Q3. Show each customer with their policies.
SELECT c.customer_name, c.city, p.policy_id, p.product, p.premium
FROM customers c
JOIN policies p ON c.customer_id = p.customer_id
ORDER BY c.customer_name;
-- Insight: one view of customer + policy data for the servicing team.

-- Q4. Which active policies are due for renewal in January 2027?
SELECT c.customer_name, p.policy_id, p.product, p.end_date
FROM policies p
JOIN customers c ON p.customer_id = c.customer_id
WHERE p.end_date BETWEEN '2027-01-01' AND '2027-01-31'
  AND p.status = 'Active'
ORDER BY p.end_date;
-- Insight: 4 renewals are due in January; send reminders in December.

-- Q5. Which premiums were paid late?
SELECT p.policy_id, c.customer_name, pay.due_date, pay.paid_date
FROM payments pay
JOIN policies p  ON pay.policy_id = p.policy_id
JOIN customers c ON p.customer_id = c.customer_id
WHERE pay.paid_date > pay.due_date;
-- Insight: 3 of 8 paid premiums came in late.

-- Q6. Which premiums are still unpaid?
SELECT p.policy_id, c.customer_name, pay.amount
FROM payments pay
JOIN policies p  ON pay.policy_id = p.policy_id
JOIN customers c ON p.customer_id = c.customer_id
WHERE pay.paid_date IS NULL;
-- Insight: both unpaid policies are the 2 lapsed ones (17,000 premium lost).

-- Q7. Which customers hold more than one policy?
SELECT c.customer_name, COUNT(p.policy_id) AS policy_count
FROM customers c
JOIN policies p ON c.customer_id = p.customer_id
GROUP BY c.customer_name
HAVING COUNT(p.policy_id) > 1;
-- Insight: 2 customers hold multiple policies; good targets for loyalty offers.

-- Q8. Which policies have a premium above the average? (subquery)
SELECT policy_id, product, premium
FROM policies
WHERE premium > (SELECT AVG(premium) FROM policies);
-- Insight: average premium is 13,050; 3 high-value policies need priority service.
