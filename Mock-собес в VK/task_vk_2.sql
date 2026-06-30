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

SELECT user_id,
       DATEDIFF(MAX(post_date), MIN(post_date)) AS days_between
FROM Posts
WHERE YEAR(post_date) = 2023
GROUP BY user_id
HAVING COUNT(*) >= 2;