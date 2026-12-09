.headers on
.mode column

-- Write your sql for each task here - you can use comment (start with --) to add notes or number them. Remember your ; at the end of each query!
-- with multiple queries in the file, sql will run then one after the other and print them all out, so I recommend testing after each one.

-- 1. Italian restaurants
-- prediction: a short list of names, maybe Bella Napoli and a couple of others
SELECT name FROM restaurants WHERE cuisine = 'Italian';

-- 2. five cheapest dishes
-- prediction: the cheapest ones, starting around a few pounds, lowest first
SELECT name, price FROM menu_items ORDER BY price ASC LIMIT 5;

-- 3. how many uni emails
-- prediction: something like 50, not the whole customer table
SELECT COUNT(*) FROM customers WHERE email LIKE '%leeds.ac.uk';

-- 4. wrong spelling of cancelled
-- prediction: no rows, the status in the table is 'cancelled' not 'Canceled'
SELECT order_id, status FROM orders WHERE status = 'Canceled';
