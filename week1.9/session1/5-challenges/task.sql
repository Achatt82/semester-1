.headers on
.mode column

-- Write your sql for each task here - you can use comment (start with --) to add notes or number them. Remember your ; at the end of each query!
-- with multiple queries in the file, sql will run then one after the other and print them all out, so I recommend testing after each one.

-- 1. every column for every driver
SELECT * FROM drivers;

-- 2. dishes from Bangkok Garden (restaurant 3)
SELECT name, price FROM menu_items WHERE restaurant_id = 3;

-- 3. Indian restaurants
SELECT name FROM restaurants WHERE cuisine = 'Indian';

-- 4. how many customers
SELECT COUNT(*) FROM customers;

-- 5. vegetarian and £8 or under, cheapest first
SELECT name, price
FROM menu_items
WHERE is_vegetarian = 1 AND price <= 8
ORDER BY price ASC;

-- 6. hygiene below 4, worst first
SELECT name, hygiene_rating
FROM restaurants
WHERE hygiene_rating < 4
ORDER BY hygiene_rating ASC, name;

-- didn't get through the rest of the sheet yet
