.headers on
.mode column

-- add tasks below
-- sqlite3 database_file.db to open the database
-- .read sql_file.sql to run the queries

-- put two inserts in one transaction so they either both happen or neither does
BEGIN;

INSERT INTO orders (order_id, customer_id, restaurant_id, status)
VALUES (9001, 12, 3, 'placed');

INSERT INTO order_items (order_id, item_id, quantity)
VALUES (9001, 87, 2);

-- can see the new rows while the transaction is still open
SELECT * FROM orders WHERE order_id = 9001;
SELECT * FROM order_items WHERE order_id = 9001;

-- change this to COMMIT if the new order should stay
ROLLBACK;

-- after rollback the order should be gone
SELECT * FROM orders WHERE order_id = 9001;
