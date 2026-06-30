DROP TABLE IF EXISTS PostShares;
DROP TABLE IF EXISTS Posts;

CREATE TABLE Posts (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    post_date DATETIME,
    content TEXT
);
INSERT INTO Posts (user_id, post_date, content) VALUES
(103, '2023-04-20 13:30:00', 'Trying out a new dessert recipe!'),
(103, '2023-09-10 17:15:00', 'Celebrating a friend''s birthday!'),
(103, '2024-02-05 22:45:00', 'Trying out a new workout routine!'),
(102, '2023-11-20 19:30:00', 'Game night with family!'),
(108, '2023-06-30 15:45:00', 'Attended an art exhibition today'),
(104, '2022-05-30 16:20:00', 'Exploring a new coffee shop'),
(104, '2024-06-25 13:30:00', 'Exploring a local farmers market'),
(102, '2024-05-20 12:00:00', 'Relaxing with some music'),
(107, '2022-07-10 18:45:00', 'Reached a fitness milestone!'),
(110, '2022-11-30 22:30:00', 'Fun day at the beach!'),
(104, '2024-07-30 14:15:00', 'Crafting a DIY project at home'),
(110, '2023-01-05 10:00:00', 'Morning jog in the neighborhood'),
(106, '2024-08-05 15:00:00', 'Sunny day for a bike ride!'),
(105, '2023-12-25 20:15:00', 'Gardening in the backyard'),
(109, '2023-10-15 18:00:00', 'Learning a new language'),
(110, '2023-05-25 14:20:00', 'Hiking in the mountains'),
(105, '2024-04-15 11:15:00', 'Productive day at work!'),
(109, '2023-03-15 12:45:00', 'Impromptu road trip with friends!'),
(105, '2022-01-10 12:30:00', 'Beautiful sunset today!'),
(108, '2024-01-01 21:00:00', 'Star gazing tonight!'),
(109, '2022-04-25 15:00:00', 'Coding all day long...'),
(109, '2022-03-20 14:15:00', 'Excited for the weekend!'),
(106, '2022-10-25 21:20:00', 'Chilling at the park with a good book'),
(104, '2022-06-05 17:30:00', 'Movie night with friends!'),
(110, '2023-02-10 11:15:00', 'Adopted a cute puppy today!'),
(109, '2023-08-05 16:30:00', 'Lazy Sunday afternoon at home'),
(105, '2022-08-15 19:15:00', 'Traveling to a new city!'),
(101, '2024-03-10 10:30:00', 'Sunday brunch with friends!'),
(110, '2022-09-20 20:00:00', 'Cooking a special dinner tonight!');

CREATE TABLE PostShares (
    id INT PRIMARY KEY AUTO_INCREMENT,
    post_id INT,
    share_date DATETIME
);
INSERT INTO PostShares (post_id, share_date) VALUES
(3, '2024-08-30 22:45:00'),
(14, '2024-01-04 20:15:00'),
(4, '2024-10-05 19:30:00'),
(2, '2024-02-19 17:15:00'),
(13, '2024-09-06 15:00:00'),
(1, '2023-05-23 13:30:00'),
(27, '2023-08-11 19:15:00'),
(24, '2023-02-23 17:30:00'),
(19, '2022-08-14 12:30:00'),
(27, '2023-05-01 19:15:00'),
(17, '2024-05-30 11:15:00'),
(20, '2024-01-02 21:00:00'),
(14, '2024-12-05 20:15:00'),
(22, '2022-05-01 14:15:00'),
(26, '2023-08-06 16:30:00'),
(5, '2023-08-14 15:45:00'),
(8, '2024-06-30 12:00:00'),
(13, '2024-08-29 15:00:00'),
(7, '2024-08-13 13:30:00'),
(12, '2023-06-30 10:00:00'),
(2, '2023-09-18 17:15:00'),
(6, '2022-08-18 16:20:00'),
(5, '2023-12-16 15:45:00'),
(12, '2023-05-14 10:00:00'),
(28, '2024-03-19 10:30:00'),
(2, '2023-09-21 17:15:00'),
(28, '2024-03-17 10:30:00'),
(16, '2023-07-20 14:20:00'),
(20, '2024-12-31 21:00:00'),
(2, '2024-07-24 17:15:00'),
(15, '2023-11-03 18:00:00'),
(29, '2023-05-10 20:00:00'),
(7, '2025-01-06 13:30:00'),
(27, '2023-02-12 19:15:00'),
(11, '2025-04-23 14:15:00'),
(26, '2024-06-20 16:30:00'),
(23, '2023-02-06 21:20:00'),
(17, '2024-08-07 11:15:00'),
(1, '2023-06-05 13:30:00');

SELECT p.user_id,
       COALESCE(COUNT(ps.id) * 1.0 / COUNT(DISTINCT p.id), 0) AS avg_shares_per_post
FROM Posts p
LEFT JOIN PostShares ps ON p.id = ps.post_id
GROUP BY p.user_id;