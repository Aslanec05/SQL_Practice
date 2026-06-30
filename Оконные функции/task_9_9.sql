DROP TABLE IF EXISTS Sales;
CREATE TABLE Sales (month INT, quantity INT);
INSERT INTO Sales (month, quantity) VALUES
(1, 180000), (2, 210000), (3, 195000),
(4, 245000), (5, 200000), (6, 230000),
(7, 275000), (8, 215000), (9, 250000),
(10, 265000), (11, 220000), (12, 290000);

SELECT month, quantity,
       SUM(quantity) OVER (PARTITION BY (month - 1) DIV 3 ORDER BY month) AS total_quantity_within_quarter
FROM Sales;