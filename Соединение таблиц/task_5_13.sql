DROP TABLE IF EXISTS Rides;
CREATE TABLE Rides (
    id INTEGER PRIMARY KEY,
    driver_id INT,
    passenger_id INT
);
DELETE FROM Rides;
INSERT INTO Rides (id, driver_id, passenger_id) VALUES
(1, 16, 19), (2, 11, 22), (3, 11, 22), (4, 7, 1), (5, 15, 9),
(6, 4, 15), (7, 10, 17), (8, 11, 22), (9, 23, 19), (10, 6, 27),
(11, 16, 15), (12, 18, 25), (13, 18, 23), (14, 3, 7), (15, 12, 23),
(16, 22, 12), (17, 6, 23), (18, 30, 22), (19, 3, 10), (20, 1, 27),
(21, 21, 9), (22, 9, 8), (23, 13, 17), (24, 19, 29), (25, 20, 3),
(26, 28, 14), (27, 9, 10), (28, 23, 19), (29, 10, 13), (30, 1, 27);

SELECT driver_id,
       (SELECT COUNT(*) FROM Rides WHERE passenger_id = d.driver_id) AS count
FROM (SELECT DISTINCT driver_id FROM Rides) d;