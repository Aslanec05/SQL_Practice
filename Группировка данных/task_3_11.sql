DROP TABLE IF EXISTS Sales;
CREATE TABLE Sales (
    id INTEGER PRIMARY KEY,
    product_name VARCHAR(255),
    sale_date DATE
);
DELETE FROM Sales;
INSERT INTO Sales (product_name, sale_date) VALUES
(' Apple iPhone 13 Pro ', '2023-01-16'),
(' Sony WH-1000XM4 Headphones ', '2023-01-16'),
(' Apple iPhone 13 Pro', '2023-01-17'),
(' PlayStation 5 ', '2023-01-19'),
(' PlayStation 5', '2023-01-22'),
(' Sony WH-1000XM4 Headphones', '2023-02-11'),
('Apple iPhOne 13 Pro ', '2023-10-10'),
('Sony wH-1000XM4 HeadPhones ', '2023-01-17'),
('PlAyStaTion 5 ', '2023-04-20'),
('ApPle iPhOne 13 PRo', '2023-01-16'),
(' playstation 5', '2023-04-20'),
('apple Iphone 13 pRo ', '2023-04-10'),
(' Sony WH-1000XM4 Headphones', '2023-03-31'),
('ApPle iPhoNe 13 Pro ', '2023-04-10'),
(' SONY WH-1000xm4 HeadPhones', '2023-03-31'),
('APPLE IPHONE 13 PRO', '2023-04-10'),
('PLAYSTATION 5', '2023-03-10'),
('SONY WH-1000XM4 HEADPHONES', '2023-03-31'),
(' apple iphone 13 pro ', '2023-04-20'),
('playstation 5', '2023-04-10');

SELECT
    LOWER(TRIM(product_name)) AS product_name,
    STRFTIME('%Y-%m', sale_date) AS sale_date,
    COUNT(*) AS total
FROM Sales
GROUP BY product_name, sale_date
ORDER BY product_name, sale_date;