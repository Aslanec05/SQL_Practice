DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    store VARCHAR(40),
    amount INT
);
INSERT INTO Orders (store, amount) VALUES
('Ozon', 101), ('PCUniverse', 799), ('PCUniverse', 99),
('DarkStore', 99), ('DarkStore', 1015), ('Ozon', 678),
('PCUniverse', 858), ('Ozon', 458), ('Ozon', 801),
('DarkStore', 325), ('Gloria Jeans', 811), ('Mvideo', 422),
('Mvideo', 667), ('Gloria Jeans', 83), ('Gloria Jeans', 1500),
('Ozon', 242), ('PCUniverse', 679), ('Gloria Jeans', 328),
('Ozon', 1), ('DarkStore', 42), ('PCUniverse', 189),
('Gloria Jeans', 317), ('DarkStore', 822), ('Mvideo', 10),
('Gloria Jeans', 400);

DELIMITER //
CREATE PROCEDURE ORDERS_COUNT(IN store_name VARCHAR(40))
BEGIN
    IF store_name IS NOT NULL THEN
        SELECT COUNT(*) AS orders_count FROM Orders WHERE store = store_name;
    ELSE
        SELECT store, COUNT(*) AS orders_count FROM Orders GROUP BY store;
    END IF;
END //
DELIMITER ;