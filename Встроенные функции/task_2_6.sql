DROP TABLE IF EXISTS Angles;
CREATE TABLE Angles (
    angle INT PRIMARY KEY
);
INSERT INTO Angles (angle) VALUES
(0), (30), (45), (60), (90), (120), (135), (150), (180),
(210), (225), (240), (270), (300), (315), (330), (360);

SELECT
    CONCAT(angle, '°') AS x,
    ROUND(SIN(RADIANS(angle)), 1) AS "sin(x)",
    ROUND(COS(RADIANS(angle)), 1) AS "cos(x)"
FROM Angles
ORDER BY angle;