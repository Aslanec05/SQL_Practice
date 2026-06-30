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
CREATE PROCEDURE ADD_ORDER(IN store_name VARCHAR(40), IN order_amount INT)
BEGIN
    IF store_name IS NULL OR order_amount IS NULL THEN
        SELECT 'Недостаточно данных о заказе' AS Error;
    ELSEIF order_amount <= 0 THEN
        SELECT 'Некорректная сумма заказа' AS Error;
    ELSE
        INSERT INTO Orders (store, amount) VALUES (store_name, order_amount);
        SELECT 'Заказ успешно добавлен' AS Success;
    END IF;
END //
DELIMITER ;