DROP TABLE IF EXISTS Ranges;
CREATE TABLE Ranges (
    id INTEGER PRIMARY KEY,
    a INT,
    b INT
);
INSERT INTO Ranges (a, b) VALUES
(0, 180),
(-1, 1),
(-10, 10),
(-90, 90),
(10, 100);

SELECT
    CONCAT('[', a, '; ', b, ']') AS "range",
    a + RANDOM() * (b - a + 1) AS random_value
FROM Ranges
ORDER BY id;