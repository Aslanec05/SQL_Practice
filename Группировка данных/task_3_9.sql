DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders (
    id INTEGER PRIMARY KEY,
    order_date DATE,
    customer_id INT,
    invoice DECIMAL(10, 2)
);
DELETE FROM Orders;
INSERT INTO Orders (order_date, customer_id, invoice) VALUES
('2023-02-05', 5, 25.50),
('2023-02-05', 5, 23.75),
('2023-02-12', 6, 3.20),
('2023-02-15', 8, 20.00),
('2023-02-20', 9, 19.99),
('2023-02-20', 10, 19.99),
('2023-02-21', 9, 0.02),
('2023-03-01', 11, 15.60),
('2023-03-01', 12, 18.75),
('2023-03-01', 11, 12.90),
('2023-03-06', 13, 30.60),
('2023-03-08', 14, 42.75),
('2023-03-08', 17, 27.40),
('2023-03-15', 18, 8.99),
('2023-03-22', 19, 60.00),
('2023-04-05', 20, 17.50),
('2023-04-11', 22, 23.80),
('2023-04-15', 22, 55.30),
('2023-04-17', 21, 13.75),
('2023-04-22', 22, 45.90);

SELECT
    CASE STRFTIME('%m', order_date)
        WHEN '01' THEN 'January'
        WHEN '02' THEN 'February'
        WHEN '03' THEN 'March'
        WHEN '04' THEN 'April'
        WHEN '05' THEN 'May'
        WHEN '06' THEN 'June'
        WHEN '07' THEN 'July'
        WHEN '08' THEN 'August'
        WHEN '09' THEN 'September'
        WHEN '10' THEN 'October'
        WHEN '11' THEN 'November'
        WHEN '12' THEN 'December'
    END AS month,
    COUNT(*) AS order_count,
    COUNT(DISTINCT customer_id) AS customer_count
FROM Orders
WHERE invoice > 20
GROUP BY month;