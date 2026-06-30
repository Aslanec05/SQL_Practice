DROP TABLE IF EXISTS Points;
CREATE TABLE Points (
    id INTEGER PRIMARY KEY,
    x INT,
    y INT
);
INSERT INTO Points (x, y) VALUES
(2, 7), (4, 8), (2, 10), (1, 1), (3, 2),
(1, 4), (5, 3), (6, 6), (9, 5);

SELECT '(' || p1.x || '; ' || p1.y || ')' AS p1,
       '(' || p2.x || '; ' || p2.y || ')' AS p2,
       ROUND(SQRT((p1.x - p2.x)*(p1.x - p2.x) + (p1.y - p2.y)*(p1.y - p2.y)), 1) AS distance
FROM Points p1
JOIN Points p2 ON p1.id < p2.id
WHERE SQRT((p1.x - p2.x)*(p1.x - p2.x) + (p1.y - p2.y)*(p1.y - p2.y)) > 5;