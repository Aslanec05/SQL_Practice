DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;

CREATE TABLE Products (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(50),
    stock INT
);
INSERT INTO Products (name, stock) VALUES
('Apple iPhone 13 Pro', 14), ('Samsung Galaxy S21', 29),
('Sony WH-1000XM4 Headphones', 1), ('Nike Air Zoom Pegasus 38', 5),
('Adidas Ultraboost 21', 19), ('Lenovo ThinkPad X1 Carbon', 49),
('Dell XPS 13 Laptop', 22), ('Canon EOS R6 Camera', 32),
('Bose QuietComfort 35 II', 75), ('Samsung 65-inch QLED TV', 11),
('LG OLED55CXPUA TV', 84), ('Apple AirPods Pro', 66),
('Fitbit Versa 3', 102), ('PlayStation 5', 14), ('Xbox Series X', 87),
('Amazon Echo Dot (4th Gen)', 11), ('GoPro HERO9 Black', 44),
('Samsung Galaxy Tab S7', 52), ('Dyson V11 Animal Vacuum', 31),
('Instant Pot Duo 7-in-1', 109);

CREATE TABLE Orders (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (product_id) REFERENCES Products(id)
);
INSERT INTO Orders (product_id, quantity) VALUES
(4, 11), (11, 4), (17, 5), (1, 20), (20, 2);

CREATE TRIGGER trg_order_insert
AFTER INSERT ON Orders
FOR EACH ROW
BEGIN
    UPDATE Products SET stock = stock - NEW.quantity WHERE id = NEW.product_id;
END;