.headers on
.mode column

-- how many dishes each restaurant has
SELECT restaurant_id, COUNT(*) AS num_items
FROM menu_items
GROUP BY restaurant_id;

-- vegetarian dishes only
SELECT restaurant_id, COUNT(*) AS veg_items
FROM menu_items
WHERE is_vegetarian = 1
GROUP BY restaurant_id;

-- restaurants with fewer than 20 orders
SELECT restaurant_id, COUNT(*) AS total_orders
FROM orders
GROUP BY restaurant_id
HAVING total_orders < 20;

-- average price of veg dishes, but only if the restaurant has at least 3 of them
SELECT restaurant_id, ROUND(AVG(price), 2) AS avg_veg_price
FROM menu_items
WHERE is_vegetarian = 1
GROUP BY restaurant_id
HAVING COUNT(*) >= 3
ORDER BY avg_veg_price DESC;
