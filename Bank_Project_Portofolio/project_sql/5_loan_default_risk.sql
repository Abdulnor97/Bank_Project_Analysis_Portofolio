-- Q5: Which borrowers are more likely to default?

SELECT
    CASE
        WHEN CM.monthly_income_usd IS NULL THEN 'Unknown'
        WHEN CM.monthly_income_usd < 300 THEN 'Below 300'
        WHEN CM.monthly_income_usd < 600 THEN 'Middle Income'
        ELSE 'High Income'
    END AS income_group,
    COUNT(*) AS total_loans,
    COUNT(*) FILTER (
        WHERE loans.status = 'Defaulted'
    ) AS defaulted_loans,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE loans.status = 'Defaulted'
        ) / COUNT(*), 1
    ) AS default_rate_percent
FROM loans
JOIN customers AS CM
    ON CM.customer_id = loans.customer_id
GROUP BY income_group
ORDER BY income_group;