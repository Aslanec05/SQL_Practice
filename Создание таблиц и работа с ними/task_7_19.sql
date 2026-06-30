DROP TABLE IF EXISTS Passengers;
DROP TABLE IF EXISTS Buses;

CREATE TABLE Buses (
    id INTEGER PRIMARY KEY,
    departure_time INT
);
INSERT INTO Buses (departure_time) VALUES
(2), (4), (7), (9), (11), (13), (15), (17), (19), (21), (1), (3), (5);

CREATE TABLE Passengers (
    id INT PRIMARY KEY,
    arrival_time INT
);
INSERT INTO Passengers (id, arrival_time) VALUES
(11, 1), (12, 5), (13, 6), (14, 7), (15, 2),
(16, 10), (17, 14), (18, 7), (19, 9), (20, 20),
(21, 3), (22, 8), (23, 11), (24, 18), (25, 4),
(26, 12), (27, 19), (28, 16), (29, 6), (30, 14);

WITH bus_times AS (
    SELECT id, departure_time,
           COALESCE(LAG(departure_time) OVER (ORDER BY departure_time), 0) AS prev_time
    FROM Buses
)
SELECT b.id AS bus_id,
       COUNT(p.id) AS passenger_count
FROM bus_times b
LEFT JOIN Passengers p ON p.arrival_time > b.prev_time AND p.arrival_time <= b.departure_time
GROUP BY b.id
ORDER BY b.id;