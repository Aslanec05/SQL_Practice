DROP TABLE IF EXISTS Reviews;
DROP TABLE IF EXISTS Products;

CREATE TABLE Products (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    avg_rating DECIMAL(3, 2)
);
INSERT INTO Products VALUES
(10, 'Instant Pot Duo 7-in-1', 5),
(20, 'Amazon Echo Dot (4th Gen)', 5),
(30, 'PlayStation 5', 5),
(40, 'Apple AirPods Pro', 5),
(50, 'Samsung 65-inch QLED TV', 5);

CREATE TABLE Reviews (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    product_id INT,
    rating INT,
    FOREIGN KEY (product_id) REFERENCES Products(id)
);
INSERT INTO Reviews (product_id, rating) VALUES
(10, 5), (20, 5), (30, 5), (40, 5), (50, 5);

CREATE TRIGGER trg_review_insert
AFTER INSERT ON Reviews
FOR EACH ROW
BEGIN
    UPDATE Products SET avg_rating = (
        SELECT ROUND(AVG(rating), 2) FROM Reviews WHERE product_id = NEW.product_id
    ) WHERE id = NEW.product_id;
END;