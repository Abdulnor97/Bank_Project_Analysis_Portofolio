WITH depositor_totals AS (
    SELECT
        a.branch_id,
        a.customer_id,
        SUM(t.amount_usd) AS total_deposits
    FROM transactions t
    JOIN accounts a
        ON a.account_id = t.account_id
    WHERE t.status = 'Success'
      AND t.transaction_type = 'Deposit'
    GROUP BY a.branch_id, a.customer_id
),
ranked_depositors AS (
    SELECT
        branch_id,
        customer_id,
        total_deposits,
        DENSE_RANK() OVER (
            PARTITION BY branch_id
            ORDER BY total_deposits DESC
        ) AS position
    FROM depositor_totals
)
SELECT
    b.branch_name,
    r.position,
    r.customer_id,
    cu.full_name,
    r.total_deposits
FROM ranked_depositors r
JOIN branches b
    ON b.branch_id = r.branch_id
JOIN customers cu
    ON cu.customer_id = r.customer_id
WHERE r.position <= 3
ORDER BY b.branch_name, r.position;