-- Problem: List each employee with their manager's name.
-- Employees without a manager (top-level) should show NULL for manager.
--
-- Table: employees
-- +----+--------+-----------+
-- | id | name   | manager_id|
-- +----+--------+-----------+
-- | 1  | Alice  | NULL      |
-- | 2  | Bob    | 1         |
-- | 3  | Carol  | 1         |
-- | 4  | Dave   | 2         |
-- +----+--------+-----------+
-- Expected:
-- Dave → Bob → Alice → NULL

-- Solution — Self JOIN
SELECT
    e.id,
    e.name AS employee,
    m.name AS manager
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.id
ORDER BY e.id;

-- A self JOIN joins the table to itself using two aliases (e = employee, m = manager).
-- LEFT JOIN ensures top-level employees (manager_id IS NULL) are still included.
