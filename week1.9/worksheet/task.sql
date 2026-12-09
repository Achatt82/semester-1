.headers on
.mode column

-- add tasks below
-- sqlite3 database_file.db to open the database
-- .read sql_file.sql to run the queries


-- Total number of relations
SELECT COUNT(*) FROM sqlite_master WHERE type = 'table';

-- Capacity of Royal Armouries station
SELECT capacity FROM stations WHERE name = "Royal Armouries";

-- The year bike 12 was added
SELECT year_added FROM bikes WHERE bike_id = 12;

-- Number of stations with exactly 16 capacity
SELECT COUNT(*) FROM stations WHERE capacity = 16;

-- Number of stations with greater than 16 capacity
SELECT COUNT(*) FROM stations WHERE capacity > 16;