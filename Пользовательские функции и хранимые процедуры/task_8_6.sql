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
('DarkStore', 325);

DELIMITER //
CREATE FUNCTION TOTAL(store_name VARCHAR(40)) RETURNS INT
DETERMINISTIC
BEGIN
    RETURN (SELECT COALESCE(SUM(amount), 0) FROM Orders WHERE store = store_name);
END //
DELIMITER ;