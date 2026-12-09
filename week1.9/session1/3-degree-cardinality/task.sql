.headers on
.mode column

-- Write your sql for each task here - you can use comment (start with --) to add notes or number them. Remember your ; at the end of each query!
-- with multiple queries in the file, sql will run then one after the other and print them all out, so I recommend testing after each one.

-- To see all the tables in a database
.tables

-- To see the attributes belonging to each table
.schema customers

-- And to see a count of the total number of tuples
-- degree = number of columns, cardinality = number of rows

-- customers has 7 columns
SELECT COUNT(*) as Cardinality FROM customers;

-- restaurants has 5 columns
.schema restaurants
SELECT COUNT(*) as Cardinality FROM restaurants;

-- menu_items has 5 columns
SELECT COUNT(*) as Cardinality FROM menu_items;

-- drivers has 4 columns
SELECT COUNT(*) as Cardinality FROM drivers;

-- orders has 7 columns
SELECT COUNT(*) as Cardinality FROM orders;

-- order_items has 3 columns (and a composite primary key)
SELECT COUNT(*) as Cardinality FROM order_items;

-- reviews has 4 columns
SELECT COUNT(*) as Cardinality FROM reviews; 