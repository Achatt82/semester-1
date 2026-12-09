.headers on
.mode column

-- add tasks below
-- sqlite3 database_file.db to open the database
-- .read sql_file.sql to run the queries

-- recap of where / order / limit

-- restaurants in LS6
SELECT name, postcode FROM restaurants WHERE postcode LIKE 'LS6%';

-- dishes under £6, dearest of those first
SELECT name, price FROM menu_items WHERE price < 6 ORDER BY price DESC;

-- 5 most recent orders
SELECT order_id, order_time, status FROM orders ORDER BY order_time DESC LIMIT 5;

-- customers who joined in 2026 and have no phone
SELECT name, joined_date FROM customers
WHERE joined_date LIKE '2026%' AND phone IS NULL;
