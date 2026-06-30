DROP TABLE IF EXISTS UserActions;
CREATE TABLE UserActions (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    event_type ENUM ('sign-in', 'like', 'comment'),
    event_date DATETIME
);
INSERT INTO UserActions (user_id, event_type, event_date) VALUES
(10, 'like', '2023-06-17 00:00:00'),
(6, 'comment', '2023-07-01 00:00:00'),
(1, 'like', '2023-06-02 00:00:00'),
(6, 'sign-in', '2023-06-10 00:00:00'),
(4, 'like', '2023-07-06 00:00:00'),
(8, 'sign-in', '2023-07-02 00:00:00'),
(3, 'sign-in', '2023-07-08 00:00:00'),
(1, 'sign-in', '2023-06-01 00:00:00'),
(2, 'comment', '2023-07-04 00:00:00'),
(6, 'comment', '2023-06-09 00:00:00'),
(5, 'sign-in', '2023-07-05 00:00:00'),
(5, 'sign-in', '2023-06-07 00:00:00'),
(8, 'comment', '2023-06-12 00:00:00'),
(4, 'comment', '2023-06-06 00:00:00'),
(5, 'like', '2023-06-08 00:00:00'),
(3, 'like', '2023-07-09 00:00:00'),
(4, 'comment', '2023-07-07 00:00:00'),
(6, 'like', '2023-06-11 00:00:00'),
(1, 'comment', '2023-06-03 00:00:00'),
(11, 'comment', '2023-06-18 00:00:00'),
(9, 'sign-in', '2023-06-13 00:00:00'),
(2, 'sign-in', '2023-06-04 00:00:00'),
(2, 'like', '2023-06-05 00:00:00'),
(9, 'comment', '2023-06-15 00:00:00'),
(11, 'sign-in', '2023-06-16 00:00:00'),
(3, 'comment', '2023-07-10 00:00:00'),
(9, 'like', '2023-06-14 00:00:00'),
(9, 'sign-in', '2023-07-19 00:00:00'),
(7, 'like', '2023-07-03 00:00:00'),
(6, 'like', '2023-06-20 00:00:00');

SELECT COUNT(*) AS number_of_active_users
FROM (
    SELECT user_id
    FROM UserActions
    WHERE MONTH(event_date) = 6 OR MONTH(event_date) = 7
    GROUP BY user_id
    HAVING SUM(CASE WHEN MONTH(event_date) = 6 THEN 1 ELSE 0 END) > 0
       AND SUM(CASE WHEN MONTH(event_date) = 7 THEN 1 ELSE 0 END) > 0
) t;