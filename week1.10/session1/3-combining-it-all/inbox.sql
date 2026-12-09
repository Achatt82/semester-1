-- email 1: average delivery fee, 2 decimal places
SELECT ROUND(AVG(delivery_fee), 2) AS avg_delivery_fee FROM orders;
-- That's the average delivery fee across every order.

-- email 2: customers with no phone number
SELECT COUNT(*) AS missing_phone FROM customers WHERE phone IS NULL;
-- This is how many customers have no phone number on file.

-- email 3: restaurants per cuisine
SELECT cuisine, COUNT(*) AS how_many
FROM restaurants
GROUP BY cuisine;
-- Each row is one cuisine and how many restaurants we have for it.

-- email 4: orders with no driver
SELECT COUNT(*) AS no_driver FROM orders WHERE driver_id IS NULL;
-- This many orders are still waiting for a driver.

-- email 5: restaurant with the most orders
SELECT restaurant_id, COUNT(*) AS num_orders
FROM orders
GROUP BY restaurant_id
ORDER BY num_orders DESC
LIMIT 1;
-- That restaurant id is the one to thank, it has the most orders.
