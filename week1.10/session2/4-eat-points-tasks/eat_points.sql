-- 1. rewards that cost 300 points or fewer, cheapest first
SELECT name, points_cost
FROM rewards
WHERE points_cost <= 300
ORDER BY points_cost ASC;

-- 2. loyalty accounts created in November 2026
SELECT COUNT(*) AS november_accounts
FROM loyalty_accounts
WHERE date_created LIKE '2026-11%';

-- 3. new reward: Free garlic bread, 150 points, bronze and above
INSERT INTO rewards (name, points_cost, tier_required)
VALUES ('Free garlic bread', 150, 'bronze');

SELECT * FROM rewards WHERE name = 'Free garlic bread';

-- 4. account 5 moves up to silver
SELECT account_id, tier FROM loyalty_accounts WHERE account_id = 5;

UPDATE loyalty_accounts
SET tier = 'silver'
WHERE account_id = 5;

SELECT account_id, tier FROM loyalty_accounts WHERE account_id = 5;

-- 5. platinum is not allowed
-- UPDATE loyalty_accounts SET tier = 'platinum' WHERE account_id = 6;
-- this errors: CHECK constraint failed
-- the tier column only allows bronze, silver or gold
