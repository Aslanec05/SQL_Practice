DROP TABLE IF EXISTS Activity;
CREATE TABLE Activity (
    user_id INT,
    action VARCHAR(10),
    question_id INT,
    answer_id INT
);
DELETE FROM Activity;
INSERT INTO Activity (user_id, action, question_id, answer_id) VALUES
(1, 'show', 102, NULL),
(1, 'skip', 102, NULL),
(2, 'show', 101, NULL),
(2, 'answer', 101, 56775),
(2, 'show', 102, NULL),
(2, 'answer', 102, 56781),
(2, 'show', 103, NULL),
(2, 'skip', 103, NULL),
(3, 'show', 103, NULL),
(3, 'answer', 103, 56777),
(3, 'show', 104, NULL),
(2, 'show', 104, NULL),
(2, 'skip', 104, NULL),
(1, 'show', 101, NULL),
(1, 'answer', 101, 56774),
(4, 'show', 103, NULL),
(4, 'answer', 104, 56776),
(4, 'show', 102, NULL),
(4, 'answer', 103, 56780),
(4, 'show', 105, NULL),
(5, 'show', 105, NULL),
(5, 'skip', 105, NULL),
(5, 'show', 105, NULL),
(5, 'answer', 105, 56782),
(5, 'show', 101, NULL),
(5, 'answer', 105, 56783),
(6, 'show', 102, NULL),
(6, 'answer', 102, 56779);

SELECT question_id
FROM Activity
GROUP BY question_id
ORDER BY
    COUNT(DISTINCT CASE WHEN action = 'answer' THEN answer_id END) * 1.0 /
    (COUNT(DISTINCT CASE WHEN action = 'show' THEN user_id END) + COUNT(DISTINCT CASE WHEN action = 'skip' THEN user_id END)) DESC,
    question_id
LIMIT 1;