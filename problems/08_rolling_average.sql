-- Problem: Calculate a 7-day rolling average of daily sales.
-- Each row should show the average of that day and the 6 days before it.
--
-- Table: daily_sales
-- +------------+--------+
-- | sale_date  | amount |
-- +------------+--------+
-- | 2024-01-01 | 100    |
-- | 2024-01-02 | 150    |
-- | 2024-01-03 | 200    |
-- | ...        | ...    |
-- +------------+--------+

-- Solution
SELECT
    sale_date,
    amount,
    ROUND(
        AVG(amount) OVER (
            ORDER BY sale_date
            ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
        ),
        2
    ) AS rolling_7day_avg
FROM daily_sales
ORDER BY sale_date;

-- ROWS BETWEEN 6 PRECEDING AND CURRENT ROW means:
-- "average this row and the 6 rows before it" = 7 days total.
-- For the first 6 rows, the window is smaller (less than 7 days of data available).
