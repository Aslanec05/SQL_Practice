DROP TABLE IF EXISTS Actions;
CREATE TABLE Actions (
    ad_id INT,
    user_id INT,
    action VARCHAR(10)
);
DELETE FROM Actions;
INSERT INTO Actions (ad_id, user_id, action) VALUES
(1, 1, 'clicked'),
(2, 2, 'clicked'),
(3, 3, 'viewed'),
(5, 5, 'ignored'),
(1, 7, 'ignored'),
(2, 7, 'viewed'),
(3, 5, 'clicked'),
(1, 4, 'viewed'),
(2, 11, 'viewed'),
(1, 2, 'clicked'),
(4, 6, 'viewed'),
(5, 8, 'ignored'),
(4, 9, 'viewed'),
(3, 10, 'viewed'),
(2, 12, 'clicked'),
(1, 13, 'clicked'),
(5, 14, 'ignored'),
(4, 15, 'clicked'),
(3, 16, 'viewed'),
(2, 17, 'clicked');

SELECT
    ad_id,
    ROUND(
        CASE
            WHEN SUM(CASE WHEN action = 'clicked' THEN 1 ELSE 0 END) + SUM(CASE WHEN action = 'viewed' THEN 1 ELSE 0 END) = 0 THEN 0
            ELSE SUM(CASE WHEN action = 'clicked' THEN 1 ELSE 0 END) * 100.0 /
                 (SUM(CASE WHEN action = 'clicked' THEN 1 ELSE 0 END) + SUM(CASE WHEN action = 'viewed' THEN 1 ELSE 0 END))
        END, 2
    ) AS rating
FROM Actions
GROUP BY ad_id
ORDER BY rating DESC;