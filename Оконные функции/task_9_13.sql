DROP TABLE IF EXISTS Sales;
CREATE TABLE Sales (month INT, quantity INT);
DELETE FROM Sales;
INSERT INTO Sales (month, quantity) VALUES
(1, 180000), (2, 210000), (3, 195000),
(4, 245000), (5, 200000), (6, 230000),
(7, 295000), (8, 215000), (9, 250000),
(10, 265000), (11, 220000), (12, 290000);

SELECT CEIL(month / 3) AS quarter,
       (ABS(MAX(CASE WHEN month % 3 = 1 THEN quantity END) -
            MAX(CASE WHEN month % 3 = 2 THEN quantity END)) +
        ABS(MAX(CASE WHEN month % 3 = 2 THEN quantity END) -
            MAX(CASE WHEN month % 3 = 0 THEN quantity END))) / 2.0 AS sales_avg_diff
FROM Sales
GROUP BY quarter;ales);