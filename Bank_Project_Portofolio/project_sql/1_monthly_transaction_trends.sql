-- Q1: How do deposits and withdrawals change month by month?
WITH clean AS (
    SELECT DISTINCT * FROM transactions WHERE status = 'Success'
),
monthly AS (
    SELECT
        DATE_TRUNC('month', transaction_time)::DATE AS month,
        COUNT(*) AS total_transactions,
        SUM(CASE WHEN transaction_type = 'Deposit' THEN amount_usd ELSE 0 END) AS total_deposits,
        SUM(CASE WHEN transaction_type = 'Withdrawal' THEN amount_usd ELSE 0 END) AS total_withdrawals
    FROM clean
    GROUP BY 1
)
SELECT *,
    total_deposits - total_withdrawals AS net_flow,
    ROUND(100.0 * (total_transactions - LAG(total_transactions) OVER (ORDER BY month))
          / LAG(total_transactions) OVER (ORDER BY month), 1) AS growth_percent
FROM monthly
ORDER BY month;
