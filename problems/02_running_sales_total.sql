-- Problem: Calculate the running total of sales amount ordered by date.
-- Show each transaction with its cumulative total up to that point.
--
-- Table: sales
-- +----+------------+--------+
-- | id | sale_date  | amount |
-- +----+------------+--------+
-- | 1  | 2024-01-01 | 500    |
-- | 2  | 2024-01-02 | 300    |
-- | 3  | 2024-01-03 | 800    |
-- | 4  | 2024-01-04 | 200    |
-- +----+------------+--------+

-- Solution
SELECT
    id,
    sale_date,
    amount,
    SUM(amount) OVER (
        ORDER BY sale_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
FROM sales
ORDER BY sale_date;

-- ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW means:
-- "sum everything from the first row up to and including this row"
-- This is the standard way to compute a running total.
