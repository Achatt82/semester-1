.headers on
.mode column

-- average menu price, rounded
SELECT ROUND(AVG(price), 2) AS avg_price FROM menu_items;

-- cheapest and most expensive
SELECT MIN(price) AS cheapest, MAX(price) AS dearest FROM menu_items;

-- COUNT(*) counts every order, COUNT(driver_id) skips the nulls
SELECT COUNT(*) AS all_orders, COUNT(driver_id) AS with_driver FROM orders;

-- orders that still have no driver
SELECT COUNT(*) AS waiting FROM orders WHERE driver_id IS NULL;

-- total of the delivery fees
SELECT ROUND(SUM(delivery_fee), 2) AS total_fees FROM orders;
