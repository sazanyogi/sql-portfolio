-- Problem: Find all products that have never been sold.
--
-- Table: products              Table: order_items
-- +----+-------------+         +----+------------+
-- | id | name        |         | id | product_id |
-- +----+-------------+         +----+------------+
-- | 1  | Laptop      |         | 1  | 1          |
-- | 2  | Mouse       |         | 2  | 3          |
-- | 3  | Keyboard    |         | 3  | 1          |
-- | 4  | Monitor     |         +----+------------+
-- +----+-------------+
-- Expected: Mouse (2), Monitor (4)

-- Solution 1 — LEFT JOIN
SELECT
    p.id,
    p.name
FROM products p
LEFT JOIN order_items oi ON p.id = oi.product_id
WHERE oi.product_id IS NULL
ORDER BY p.id;

-- Solution 2 — NOT EXISTS
SELECT id, name
FROM products p
WHERE NOT EXISTS (
    SELECT 1 FROM order_items oi
    WHERE oi.product_id = p.id
);

-- Both return the same result. NOT EXISTS is generally faster on large datasets
-- because it stops scanning as soon as one match is found.
