-- Problem: Find the top 3 highest salaries in each department.
-- If two employees have the same salary, they share the same rank.
--
-- Table: employees
-- +--------+------------+--------+
-- | emp_id | department | salary |
-- +--------+------------+--------+
-- | 1      | Sales      | 90000  |
-- | 2      | Sales      | 85000  |
-- | 3      | Sales      | 85000  |
-- | 4      | Sales      | 70000  |
-- | 5      | IT         | 95000  |
-- | 6      | IT         | 88000  |
-- | 7      | IT         | 72000  |
-- +--------+------------+--------+

-- Solution
WITH ranked AS (
    SELECT
        emp_id,
        department,
        salary,
        DENSE_RANK() OVER (
            PARTITION BY department
            ORDER BY salary DESC
        ) AS salary_rank
    FROM employees
)
SELECT
    emp_id,
    department,
    salary,
    salary_rank
FROM ranked
WHERE salary_rank <= 3
ORDER BY department, salary_rank;

-- Why DENSE_RANK and not ROW_NUMBER?
-- ROW_NUMBER gives unique ranks even for ties (85000 would be rank 2 and 3).
-- DENSE_RANK gives tied employees the same rank — which is what the question asks for.
