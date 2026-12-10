-- W1

SELECT
    m.membership,
    COUNT(t.trip_id) AS trip_count,
    ROUND(SUM(t.cost), 2) AS total_cost
FROM members m
JOIN trips t ON m.member_id = t.member_id
GROUP BY m.membership
ORDER BY trip_count DESC;

-- W2

SELECT
    m.first_name,
    m.last_name,
    COUNT(t.trip_id) AS trip_count
FROM members m
JOIN trips t ON m.member_id = t.member_id
GROUP BY m.member_id, m.first_name, m.last_name
HAVING COUNT(t.trip_id) > 10
ORDER BY trip_count DESC, m.last_name ASC;

-- W3

SELECT
    t.trip_id,
    m.last_name,
    s.name,
    t.duration_mins
FROM trips t
JOIN members m ON t.member_id = m.member_id
JOIN stations s ON t.start_station = s.station_id
WHERE t.duration_mins > 60
ORDER BY t.duration_mins DESC;

-- W4

SELECT
    s.name,
    COUNT(t.trip_id) AS trip_count
FROM stations s
JOIN trips t ON s.station_id = t.start_station
WHERE t.start_time LIKE '2026-11%'
GROUP BY s.station_id, s.name
HAVING COUNT(t.trip_id) > 5
ORDER BY trip_count DESC, s.name ASC;

-- W5

SELECT
    m.last_name,
    ROUND(SUM(t.cost), 2) AS total_spent
FROM members m
JOIN trips t ON m.member_id = t.member_id
JOIN bikes b ON t.bike_id = b.bike_id
WHERE b.bike_type = 'electric'
GROUP BY m.member_id, m.last_name
HAVING SUM(t.cost) > 50
ORDER BY total_spent DESC;