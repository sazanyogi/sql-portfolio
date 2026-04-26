-- Problem: Find all duplicate emails in a users table.
-- Return the email and how many times it appears.
--
-- Table: users
-- +----+------------------+
-- | id | email            |
-- +----+------------------+
-- | 1  | alice@gmail.com  |
-- | 2  | bob@gmail.com    |
-- | 3  | alice@gmail.com  |
-- | 4  | carol@gmail.com  |
-- | 5  | bob@gmail.com    |
-- +----+------------------+
-- Expected: alice@gmail.com (2), bob@gmail.com (2)

-- Solution 1 — GROUP BY + HAVING
SELECT
    email,
    COUNT(*) AS occurrences
FROM users
GROUP BY email
HAVING COUNT(*) > 1
ORDER BY occurrences DESC;

-- Solution 2 — CTE to also return full rows (with id)
WITH dupes AS (
    SELECT email
    FROM users
    GROUP BY email
    HAVING COUNT(*) > 1
)
SELECT u.id, u.email
FROM users u
INNER JOIN dupes d ON u.email = d.email
ORDER BY u.email, u.id;

-- HAVING filters after GROUP BY — it's the WHERE clause for aggregated results.
