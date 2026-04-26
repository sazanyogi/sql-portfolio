-- Problem: Calculate month-over-month revenue growth as a percentage.
-- Show each month, its revenue, previous month revenue, and % change.
--
-- Table: monthly_revenue
-- +---------+---------+
-- | month   | revenue |
-- +---------+---------+
-- | 2024-01 | 10000   |
-- | 2024-02 | 12000   |
-- | 2024-03 | 11000   |
-- | 2024-04 | 15000   |
-- +---------+---------+

-- Solution
WITH monthly AS (
    SELECT
        month,
        revenue,
        LAG(revenue) OVER (ORDER BY month) AS prev_revenue
    FROM monthly_revenue
)
SELECT
    month,
    revenue,
    prev_revenue,
    ROUND(
        (revenue - prev_revenue) * 100.0 / prev_revenue,
        2
    ) AS mom_growth_pct
FROM monthly
WHERE prev_revenue IS NOT NULL
ORDER BY month;

-- LAG() looks at the previous row's value in the ordered result.
-- First month has no previous row so it returns NULL — filtered out with WHERE.
