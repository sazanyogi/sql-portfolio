-- Problem: Find the second highest salary in the employees table.
-- Return NULL if there is no second highest salary.
--
-- Table: employees
-- +----+--------+
-- | id | salary |
-- +----+--------+
-- | 1  | 90000  |
-- | 2  | 85000  |
-- | 3  | 85000  |
-- | 4  | 70000  |
-- +----+--------+
-- Expected: 85000

-- Solution 1 — Subquery (most portable)
SELECT MAX(salary) AS second_highest
FROM employees
WHERE salary < (SELECT MAX(salary) FROM employees);

-- Solution 2 — OFFSET (clean and readable)
SELECT DISTINCT salary AS second_highest
FROM employees
ORDER BY salary DESC
LIMIT 1 OFFSET 1;

-- Solution 3 — Window function (handles NULLs cleanly)
WITH ranked AS (
    SELECT
        salary,
        DENSE_RANK() OVER (ORDER BY salary DESC) AS rnk
    FROM employees
)
SELECT salary AS second_highest
FROM ranked
WHERE rnk = 2
LIMIT 1;

-- Solution 1 is the safest — works even if there is no second highest (returns NULL).
-- OFFSET can return empty result instead of NULL.
