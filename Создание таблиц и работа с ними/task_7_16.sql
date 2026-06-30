DROP TABLE IF EXISTS Relations;
CREATE TABLE Relations (
    user_id INT,
    follower_id INT
);
DELETE FROM Relations;
INSERT INTO Relations (user_id, follower_id) VALUES
(1, 3), (2, 3), (7, 3), (1, 4), (2, 4), (7, 4),
(1, 5), (2, 6), (7, 5), (3, 1), (4, 1), (3, 2),
(4, 2), (5, 1), (6, 2), (5, 7), (6, 7), (5, 4),
(7, 6), (6, 5);

CREATE VIEW MostCommonFollowers AS
WITH pairs AS (
    SELECT r1.user_id AS u1, r2.user_id AS u2, COUNT(*) AS common
    FROM Relations r1
    JOIN Relations r2 ON r1.follower_id = r2.follower_id AND r1.user_id < r2.user_id
    GROUP BY r1.user_id, r2.user_id
)
SELECT u1 AS user1_id, u2 AS user2_id
FROM pairs
WHERE common = (SELECT MAX(common) FROM pairs);