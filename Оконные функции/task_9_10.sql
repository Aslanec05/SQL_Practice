DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    date DATE,
    amount INT
);
INSERT INTO Orders (date, amount) VALUES
('2024-01-01', 100), ('2024-01-02', 200), ('2024-01-02', 150),
('2024-01-03', 300), ('2024-01-04', 75), ('2024-01-05', 120),
('2024-01-05', 250), ('2024-01-05', 180), ('2024-01-06', 90),
('2024-01-07', 210);

SELECT id, date, amount,
       AVG(amount) OVER (ORDER BY date RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS avg_amount
FROM Orders;