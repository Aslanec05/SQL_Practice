DROP TABLE IF EXISTS Sales;
CREATE TABLE Sales (month INT, quantity INT);
INSERT INTO Sales (month, quantity) VALUES
(1, 180000), (2, 210000), (3, 195000),
(4, 245000), (5, 200000), (6, 230000),
(7, 295000), (8, 215000), (9, 250000),
(10, 265000), (11, 220000), (12, 290000);

SELECT month, quantity,
       LEAD(quantity) OVER (ORDER BY month) - quantity AS next_month_sales_diff
FROM Sales
WHERE month < (SELECT MAX(month) FROM Sales);