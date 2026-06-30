DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;

CREATE TABLE Products (
    id INTEGER PRIMARY KEY,
    name VARCHAR(50),
    category VARCHAR(40),
    price INT
);
INSERT INTO Products (name, category, price) VALUES
('Apple iPhone 13 Pro', 'Electronics', 1099),
('Samsung Galaxy S21', 'Electronics', 999),
('Sony WH-1000XM4 Headphones', 'Electronics', 299),
('Nike Air Zoom Pegasus 38', 'Footwear', 120),
('Adidas Ultraboost 21', 'Footwear', 180),
('Lenovo ThinkPad X1 Carbon', 'Electronics', 1499),
('Dell XPS 13 Laptop', 'Electronics', 1199),
('Canon EOS R6 Camera', 'Electronics', 2499),
('Bose QuietComfort 35 II', 'Electronics', 299),
('Samsung 65-inch QLED TV', 'Electronics', 1499),
('LG OLED55CXPUA TV', 'Electronics', 1799),
('Apple AirPods Pro', 'Electronics', 249),
('Fitbit Versa 3', 'Electronics', 199),
('PlayStation 5', 'Electronics', 499),
('Xbox Series X', 'Electronics', 499),
('Amazon Echo Dot (4th Gen)', 'Electronics', 49),
('GoPro HERO9 Black', 'Electronics', 349),
('Samsung Galaxy Tab S7', 'Electronics', 649),
('Dyson V11 Animal Vacuum', 'Appliances', 599),
('Instant Pot Duo 7-in-1', 'Appliances', 89);

CREATE TABLE Orders (
    id INTEGER PRIMARY KEY,
    product_id INT,
    quantity INT,
    FOREIGN KEY (product_id) REFERENCES Products(id)
);
DELETE FROM Orders;
INSERT INTO Orders (product_id, quantity) VALUES
(4, 11), (11, 4), (17, 5), (1, 20), (20, 2);

CREATE VIEW CategorySalesSummary AS
SELECT p.category, SUM(p.price * o.quantity) AS total
FROM Products p
JOIN Orders o ON p.id = o.product_id
GROUP BY p.category;