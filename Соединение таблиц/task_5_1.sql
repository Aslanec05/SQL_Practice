DROP TABLE IF EXISTS Sales;
DROP TABLE IF EXISTS Products;

CREATE TABLE Products (
    id INTEGER PRIMARY KEY,
    name VARCHAR(50),
    price INT
);
INSERT INTO Products (name, price) VALUES
('Apple iPhone 13 Pro', 900),
('Samsung Galaxy S21', 600),
('Lenovo ThinkPad X1 Carbon', 1400),
('Dell XPS 13', 600),
('Canon EOS R6', 1900);

CREATE TABLE Sales (
    id INTEGER PRIMARY KEY,
    product_id INT,
    sale_date DATE
);
DELETE FROM Sales;
INSERT INTO Sales (id, product_id, sale_date) VALUES
(1, 1, '2023-09-11'),
(2, 2, '2023-09-11'),
(3, 1, '2023-09-11'),
(4, 3, '2023-09-12'),
(5, 4, '2023-09-12'),
(6, 1, '2023-09-12'),
(7, 4, '2023-09-12'),
(8, 4, '2023-09-13'),
(9, 3, '2023-09-13'),
(10, 1, '2023-09-14');

SELECT p.name AS bestseller
FROM Products p
JOIN Sales s ON p.id = s.product_id
WHERE s.sale_date = '2023-09-12'
GROUP BY p.id
ORDER BY COUNT(*) DESC
LIMIT 1;