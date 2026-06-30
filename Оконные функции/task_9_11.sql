DROP TABLE IF EXISTS Sales;
CREATE TABLE Sales (day DATE, quantity INT);
INSERT INTO Sales (day, quantity) VALUES
('2024-01-01', 180000), ('2024-01-02', 210000),
('2024-01-03', 195000), ('2024-01-04', 195000),
('2024-01-07', 200000), ('2024-01-08', 190000),
('2024-01-09', 275000), ('2024-01-12', 215000),
('2024-01-14', 250000), ('2024-01-15', 215000);

SELECT day, quantity,
       CASE
           WHEN LAG(day) OVER (ORDER BY day) IS NULL THEN 'unknown'
           WHEN quantity > LAG(quantity) OVER (ORDER BY day) THEN 'yes'
           ELSE 'no'
       END AS sales_better_than_yesterday
FROM Sales;