.headers on
.mode column

.tables

-- primary keys are the id columns, order_items uses both order_id and item_id
.schema customers
.schema orders
.schema order_items
.schema reviews

-- email has to be unique, and a review can only belong to one order
-- (the UNIQUE on reviews.order_id)

-- this would fail, customer 1 already exists:
-- INSERT INTO customers (customer_id, name, email) VALUES (1, 'Test', 'test@mail.com');

-- this would fail too, email is already used (unique constraint)
-- INSERT INTO customers (name, email) VALUES ('Test', 'adam.obrien@leeds.ac.uk');

-- foreign key: an order has to point at a real customer
-- sqlite only checks this if foreign keys are on
-- PRAGMA foreign_keys = ON;
-- INSERT INTO orders (customer_id, restaurant_id) VALUES (99999, 1);
