DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders (
    id INTEGER PRIMARY KEY,
    product_id INT,
    quantity INT,
    purchase_date DATE
);
DELETE FROM Orders;
INSERT INTO Orders (product_id, quantity, purchase_date) VALUES
(1, 7, '2020-03-16'), (1, 4, '2020-05-02'), (1, 7, '2020-07-10'),
(1, 6, '2021-02-23'), (1, 5, '2021-05-21'), (1, 6, '2021-10-11'),
(3, 5, '2019-08-08'), (8, 1, '2021-06-03'), (2, 5, '2023-12-25'),
(7, 7, '2022-07-10'), (3, 5, '2019-09-24'), (8, 5, '2022-07-29'),
(7, 5, '2023-01-16'), (3, 7, '2022-12-21'), (3, 3, '2021-06-16'),
(3, 7, '2019-06-11'), (8, 3, '2021-06-13'), (8, 1, '2020-05-25'),
(3, 3, '2023-06-14'), (8, 5, '2022-01-13'), (7, 9, '2023-07-19'),
(5, 3, '2023-12-01'), (4, 8, '2022-02-15'), (3, 7, '2020-09-06'),
(8, 3, '2020-11-23'), (4, 9, '2023-10-05'), (7, 2, '2023-10-12'),
(8, 5, '2020-01-03'), (6, 6, '2022-06-21'), (8, 6, '2021-07-01'),
(3, 4, '2018-12-26'), (3, 5, '2019-08-11'), (3, 7, '2022-02-21'),
(3, 5, '2018-09-04'), (7, 3, '2022-03-07'), (6, 5, '2021-01-01'),
(3, 4, '2022-03-18'), (5, 2, '2023-01-31'), (8, 7, '2022-07-19'),
(7, 3, '2022-10-27'), (2, 6, '2023-10-16'), (8, 5, '2020-08-04'),
(4, 7, '2022-08-28');

CREATE VIEW PopularProducts AS
WITH yearly AS (
    SELECT product_id, STRFTIME('%Y', purchase_date) AS yr, COUNT(*) AS cnt
    FROM Orders
    GROUP BY product_id, yr
)
SELECT DISTINCT y1.product_id
FROM yearly y1
JOIN yearly y2 ON y1.product_id = y2.product_id AND CAST(y1.yr AS INT) + 1 = CAST(y2.yr AS INT)
WHERE y1.cnt >= 3 AND y2.cnt >= 3;