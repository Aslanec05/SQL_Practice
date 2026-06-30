DROP TABLE IF EXISTS Sales;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Categories;

CREATE TABLE Categories (
    id INTEGER PRIMARY KEY,
    name VARCHAR(50)
);
INSERT INTO Categories (name) VALUES
('Laptops'), ('Smartphones'), ('Cameras');

CREATE TABLE Products (
    id INTEGER PRIMARY KEY,
    category_id INT,
    name VARCHAR(50),
    price INT
);
INSERT INTO Products (name, category_id, price) VALUES
('Apple iPhone 13 Pro', 2, 900),
('Samsung Galaxy S21', 2, 600),
('Lenovo ThinkPad X1 Carbon', 1, 1400),
('Dell XPS 13', 1, 600),
('Canon EOS R6', 3, 1900);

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
(4, 2, '2023-09-12'),
(5, 4, '2023-09-12'),
(6, 1, '2023-09-12'),
(7, 4, '2023-09-12'),
(8, 4, '2023-09-13'),
(9, 4, '2023-09-13'),
(10, 1, '2023-09-14');

SELECT c.name AS category,
       ROUND(COALESCE(AVG(p.price), 0)) || '€' AS avg_amount
FROM Categories c
JOIN Products p ON c.id = p.category_id
LEFT JOIN Sales s ON p.id = s.product_id
GROUP BY c.id;