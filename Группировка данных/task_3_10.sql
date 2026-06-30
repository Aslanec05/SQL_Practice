DROP TABLE IF EXISTS Views;
CREATE TABLE Views (
    article_id INT,
    author_id INT,
    viewer_id INT,
    view_date DATE
);
DELETE FROM Views;
INSERT INTO Views (article_id, author_id, viewer_id, view_date) VALUES
(7, 5, 17, '2023-08-04'),
(2, 6, 6, '2023-08-01'),
(2, 10, 5, '2023-08-01'),
(10, 2, 22, '2023-08-05'),
(1, 2, 3, '2023-08-01'),
(6, 7, 17, '2023-08-04'),
(3, 6, 9, '2023-08-02'),
(1, 2, 5, '2023-08-01'),
(3, 10, 13, '2023-08-03'),
(1, 2, 2, '2023-08-01'),
(6, 7, 13, '2023-08-02'),
(3, 10, 5, '2023-08-02'),
(6, 7, 5, '2023-08-03'),
(2, 6, 8, '2023-08-02'),
(3, 10, 12, '2023-08-02'),
(9, 10, 20, '2023-08-05'),
(3, 6, 5, '2023-08-02'),
(8, 8, 18, '2023-08-04'),
(4, 13, 5, '2023-08-03'),
(8, 8, 18, '2023-08-04');

SELECT viewer_id
FROM Views
GROUP BY viewer_id, view_date
HAVING COUNT(DISTINCT article_id) > 1
ORDER BY viewer_id;