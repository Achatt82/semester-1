.headers on
.mode column

-- add tasks below
-- sqlite3 database_file.db to open the database
-- .read sql_file.sql to run the queries

-- YOU SHOULD RUN ANY 'UPDATES' AS SELECTS FIRST - it's very easy to accidentally update more than you intended..

-- postcodes have extra spaces and some are lowercase
SELECT restaurant_id, postcode FROM restaurants
WHERE postcode != upper(trim(postcode));

SELECT customer_id, postcode FROM customers
WHERE postcode IS NOT NULL AND postcode != upper(trim(postcode));

UPDATE restaurants SET postcode = upper(trim(postcode));
UPDATE customers SET postcode = upper(trim(postcode)) WHERE postcode IS NOT NULL;

-- cuisine is mixed case, so 'indian' and 'Indian' look like different cuisines
SELECT cuisine, COUNT(*) FROM restaurants GROUP BY cuisine;

UPDATE restaurants SET cuisine = 'American' WHERE lower(trim(cuisine)) = 'american';
UPDATE restaurants SET cuisine = 'Caribbean' WHERE lower(trim(cuisine)) = 'caribbean';
UPDATE restaurants SET cuisine = 'Chinese' WHERE lower(trim(cuisine)) = 'chinese';
UPDATE restaurants SET cuisine = 'Greek' WHERE lower(trim(cuisine)) = 'greek';
UPDATE restaurants SET cuisine = 'Indian' WHERE lower(trim(cuisine)) = 'indian';
UPDATE restaurants SET cuisine = 'Italian' WHERE lower(trim(cuisine)) = 'italian';
UPDATE restaurants SET cuisine = 'Japanese' WHERE lower(trim(cuisine)) = 'japanese';
UPDATE restaurants SET cuisine = 'Korean' WHERE lower(trim(cuisine)) = 'korean';
UPDATE restaurants SET cuisine = 'Lebanese' WHERE lower(trim(cuisine)) = 'lebanese';
UPDATE restaurants SET cuisine = 'Mexican' WHERE lower(trim(cuisine)) = 'mexican';
UPDATE restaurants SET cuisine = 'Thai' WHERE lower(trim(cuisine)) = 'thai';
UPDATE restaurants SET cuisine = 'Turkish' WHERE lower(trim(cuisine)) = 'turkish';
UPDATE restaurants SET cuisine = 'Vietnamese' WHERE lower(trim(cuisine)) = 'vietnamese';

-- check it
SELECT cuisine, COUNT(*) FROM restaurants GROUP BY cuisine;

-- there is a second Spice Route (restaurant 99) with its own orders and menu
-- I didn't delete it, because those orders would break if the restaurant vanished
SELECT restaurant_id, name FROM restaurants WHERE name = 'Spice Route';
