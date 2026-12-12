-- Q3: Which channels do customers use, and is it changing?
WITH channels AS (
    SELECT DISTINCT * 
    FROM transactions WHERE status = 'Success'
)
SELECT
    EXTRACT(YEAR FROM transaction_time) AS year,
    COALESCE(channel, 'Unknown') AS channel_name,
    COUNT(*) AS total_transactions,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY EXTRACT(YEAR FROM transaction_time)), 1) AS percent_of_year
FROM channels
GROUP BY year, channel_name
ORDER BY year, total_transactions DESC;
