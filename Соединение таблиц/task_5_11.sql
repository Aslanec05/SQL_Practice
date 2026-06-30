DROP TABLE IF EXISTS Submissions;
CREATE TABLE Submissions (
    sub_id INT,
    parent_id INT
);
DELETE FROM Submissions;
INSERT INTO Submissions (sub_id, parent_id) VALUES
(6, NULL), (9, NULL), (15, 9), (14, 9), (2, 8),
(8, NULL), (7, 1), (3, 1), (11, 1), (1, NULL),
(10, 9), (12, 6), (13, NULL), (4, 6);

SELECT p.sub_id AS post_id,
       COUNT(c.sub_id) AS number_of_comments
FROM (SELECT sub_id FROM Submissions WHERE parent_id IS NULL) p
LEFT JOIN Submissions c ON p.sub_id = c.parent_id
GROUP BY p.sub_id
ORDER BY post_id DESC;