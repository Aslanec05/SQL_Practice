DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders (
    id INT,
    product_id INT,
    quantity INT
);
DELETE FROM Orders;
INSERT INTO Orders (id, product_id, quantity) VALUES
(1, 1, 12), (1, 2, 8), (1, 3, 10),
(2, 1, 9), (2, 4, 5), (2, 5, 6),
(3, 3, 8), (3, 4, 18),
(4, 5, 4), (4, 6, 8),
(5, 7, 9), (5, 8, 9),
(6, 2, 12), (6, 5, 3),
(7, 3, 10), (7, 4, 13),
(8, 1, 7), (8, 6, 6),
(9, 7, 8), (9, 8, 18);

SELECT DISTINCT o.id
FROM Orders o
WHERE o.quantity > (
    SELECT AVG(o2.quantity)
    FROM Orders o2
    WHERE o2.id != o.id
    GROUP BY o2.id
    ORDER BY AVG(o2.quantity)
    LIMIT 1
);