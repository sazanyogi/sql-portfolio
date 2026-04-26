-- Problem: Calculate the monthly user retention rate.
-- Retention = users who were active in month N and also active in month N+1.
--
-- Table: user_activity
-- +---------+------------+
-- | user_id | event_date |
-- +---------+------------+
-- | 1       | 2024-01-05 |
-- | 1       | 2024-02-10 |
-- | 2       | 2024-01-15 |
-- | 3       | 2024-01-20 |
-- | 3       | 2024-02-22 |
-- +---------+------------+

-- Solution
WITH monthly_users AS (
    SELECT DISTINCT
        user_id,
        DATE_TRUNC('month', event_date) AS active_month
    FROM user_activity
),
retention AS (
    SELECT
        curr.active_month,
        COUNT(DISTINCT curr.user_id) AS active_users,
        COUNT(DISTINCT next.user_id) AS retained_users
    FROM monthly_users curr
    LEFT JOIN monthly_users next
        ON curr.user_id = next.user_id
        AND next.active_month = curr.active_month + INTERVAL '1 month'
    GROUP BY curr.active_month
)
SELECT
    active_month,
    active_users,
    retained_users,
    ROUND(retained_users * 100.0 / active_users, 2) AS retention_rate_pct
FROM retention
ORDER BY active_month;

-- DATE_TRUNC truncates a date to the start of the month — groups all days in Jan → 2024-01-01.
-- Self-join on next month finds which users appeared in both months.
