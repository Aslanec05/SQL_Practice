DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    store VARCHAR(40),
    amount INT,
    status VARCHAR(40)
);
INSERT INTO Orders (store, amount, status) VALUES
('Ozon', 101, 'Created'), ('PCUniverse', 799, 'Shipped'),
('PCUniverse', 99, 'Delivered'), ('DarkStore', 99, 'Created'),
('DarkStore', 1015, 'Shipped'), ('Ozon', 678, 'Delivered'),
('PCUniverse', 858, 'Delivered'), ('Ozon', 458, 'Created'),
('Ozon', 801, 'Shipped'), ('DarkStore', 325, 'Delivered'),
('Gloria Jeans', 811, 'Delivered'), ('Mvideo', 422, 'Created'),
('Mvideo', 667, 'Shipped'), ('Gloria Jeans', 83, 'Delivered'),
('Gloria Jeans', 1500, 'Shipped'), ('Ozon', 242, 'Delivered'),
('PCUniverse', 679, 'Created'), ('Gloria Jeans', 328, 'Delivered'),
('Ozon', 1, 'Delivered'), ('DarkStore', 42, 'Shipped'),
('PCUniverse', 189, 'Delivered'), ('Gloria Jeans', 317, 'Shipped'),
('DarkStore', 822, 'Delivered'), ('Mvideo', 10, 'Created'),
('Gloria Jeans', 400, 'Delivered');

DELIMITER //
CREATE PROCEDURE UPDATE_ORDER_STATUS(IN order_id INT, OUT updated_status VARCHAR(40))
BEGIN
    DECLARE cur_status VARCHAR(40);
    SELECT status INTO cur_status FROM Orders WHERE id = order_id;
    IF cur_status = 'Created' THEN
        SET updated_status = 'Shipped';
    ELSEIF cur_status = 'Shipped' THEN
        SET updated_status = 'Delivered';
    ELSEIF cur_status = 'Delivered' THEN
        SET updated_status = 'Completed';
    END IF;
    UPDATE Orders SET status = updated_status WHERE id = order_id;
END //
DELIMITER ;