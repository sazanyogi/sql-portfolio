-- Problem: Find all customers who have never placed an order.
--
-- Table: customers          Table: orders
-- +----+----------+         +----+-------------+
-- | id | name     |         | id | customer_id |
-- +----+----------+         +----+-------------+
-- | 1  | Alice    |         | 1  | 1           |
-- | 2  | Bob      |         | 2  | 3           |
-- | 3  | Carol    |         | 3  | 1           |
-- | 4  | Dave     |         +----+-------------+
-- +----+----------+
-- Expected: Bob (2), Dave (4)

-- Solution 1 — LEFT JOIN (most readable)
SELECT
    c.id,
    c.name
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
WHERE o.customer_id IS NULL;

-- Solution 2 — NOT EXISTS (most efficient on large tables)
SELECT id, name
FROM customers c
WHERE NOT EXISTS (
    SELECT 1 FROM orders o
    WHERE o.customer_id = c.id
);

-- Solution 3 — NOT IN (simple but avoid on NULLable columns)
SELECT id, name
FROM customers
WHERE id NOT IN (SELECT customer_id FROM orders);
