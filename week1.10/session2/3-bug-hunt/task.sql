-- To un-comment the later tasks remove /* and */.


-- 1
-- restaurant_id was ambiguous, both tables have that column
SELECT r.restaurant_id, r.name
FROM orders o
JOIN restaurants r
  ON o.restaurant_id = r.restaurant_id;


-- 2
-- was joining the driver on the customer id
SELECT o.order_id, d.name
FROM orders o
JOIN drivers d
  ON o.driver_id = d.driver_id;

-- 3
-- the join had no ON, so it matched every customer with every order
SELECT o.order_id, c.name
FROM orders o
JOIN customers c
  ON o.customer_id = c.customer_id;


-- 4
-- order_id is not the same thing as item_id, have to go through order_items
SELECT o.order_id, m.name
FROM orders o
JOIN order_items oi
  ON o.order_id = oi.order_id
JOIN menu_items m
  ON oi.item_id = m.item_id;

-- 5
-- count without group by just gave one total for the whole table
SELECT r.name, COUNT(*)
FROM orders o
JOIN restaurants r
  ON o.restaurant_id = r.restaurant_id
GROUP BY r.restaurant_id, r.name;
