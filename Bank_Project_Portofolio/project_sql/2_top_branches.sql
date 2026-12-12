-- Q2: Which branches have the most transactions and money?
WITH clean AS (
    SELECT DISTINCT * FROM transactions WHERE status = 'Success'
)
SELECT
    b.branch_name,
    b.city,
    COUNT(*) AS total_transactions,
    SUM(c.amount_usd) AS total_amount
FROM clean c
JOIN accounts a ON a.account_id = c.account_id
JOIN branches b ON b.branch_id = a.branch_id
GROUP BY b.branch_id, b.branch_name, b.city
ORDER BY total_amount DESC
LIMIT 10;
