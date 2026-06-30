DROP TABLE IF EXISTS Events;
DROP TABLE IF EXISTS FriendshipStatus;

CREATE TABLE FriendshipStatus (
    user_a_id INT,
    user_b_id INT,
    status ENUM ('friends', 'not_friends')
);
INSERT INTO FriendshipStatus (user_a_id, user_b_id, status) VALUES
(12, 2, 'friends'), (13, 4, 'not_friends'), (2, 7, 'not_friends'),
(1, 4, 'friends'), (1, 13, 'not_friends'), (7, 1, 'not_friends'),
(12, 1, 'friends'), (4, 13, 'not_friends'), (13, 1, 'not_friends'),
(13, 2, 'not_friends'), (2, 13, 'not_friends'), (7, 13, 'friends'),
(2, 1, 'not_friends'), (4, 2, 'friends'), (1, 12, 'friends'),
(7, 4, 'not_friends'), (12, 7, 'not_friends'), (4, 7, 'not_friends'),
(13, 7, 'friends'), (1, 7, 'not_friends'), (2, 4, 'friends'),
(13, 12, 'friends'), (4, 1, 'friends'), (7, 2, 'not_friends'),
(1, 2, 'not_friends'), (2, 12, 'friends'), (12, 13, 'friends'),
(4, 12, 'not_friends'), (7, 12, 'not_friends'), (12, 4, 'not_friends');

CREATE TABLE Events (
    user_id INT,
    event_id INT,
    event_type ENUM ('public', 'private'),
    attendance_status ENUM ('going', 'maybe', 'not_going'),
    event_date DATE
);
INSERT INTO Events VALUES
(13, 107, 'private', 'going', '2023-08-26'), (12, 106, 'public', 'going', '2023-05-27'),
(7, 101, 'public', 'going', '2023-12-26'), (2, 104, 'public', 'going', '2023-09-01'),
(4, 114, 'private', 'going', '2023-04-11'), (7, 115, 'public', 'going', '2023-08-13'),
(1, 119, 'private', 'going', '2023-05-14'), (13, 112, 'public', 'going', '2023-12-02'),
(1, 117, 'public', 'not_going', '2023-12-02'), (7, 111, 'private', 'going', '2023-06-22'),
(2, 118, 'private', 'maybe', '2023-03-28'), (2, 113, 'public', 'maybe', '2023-03-12'),
(1, 114, 'private', 'not_going', '2023-04-11'), (4, 119, 'private', 'going', '2023-05-14'),
(12, 101, 'public', 'going', '2023-12-26'), (4, 101, 'public', 'maybe', '2023-12-26'),
(13, 111, 'private', 'going', '2023-06-22'), (7, 118, 'private', 'maybe', '2023-03-28'),
(2, 101, 'public', 'going', '2023-12-26'), (12, 107, 'private', 'maybe', '2023-08-26'),
(12, 112, 'public', 'going', '2023-12-02'), (4, 116, 'public', 'going', '2023-11-26'),
(4, 108, 'public', 'maybe', '2023-11-09'), (1, 107, 'private', 'going', '2023-08-26'),
(1, 108, 'public', 'going', '2023-11-09'), (7, 112, 'public', 'maybe', '2023-12-02'),
(2, 115, 'public', 'going', '2023-08-13'), (4, 120, 'private', 'maybe', '2023-12-16'),
(12, 120, 'private', 'going', '2023-12-16'), (1, 111, 'private', 'not_going', '2023-06-22'),
(7, 120, 'private', 'going', '2023-12-16'), (1, 104, 'public', 'going', '2023-09-01'),
(2, 120, 'private', 'maybe', '2023-12-16'), (1, 115, 'public', 'going', '2023-08-13'),
(12, 114, 'private', 'maybe', '2023-04-11'), (13, 120, 'private', 'not_going', '2023-12-16'),
(4, 111, 'private', 'going', '2023-06-22'), (13, 108, 'public', 'maybe', '2023-11-09'),
(7, 105, 'public', 'going', '2023-02-25'), (1, 113, 'public', 'going', '2023-03-12'),
(2, 108, 'public', 'not_going', '2023-11-09'), (7, 104, 'public', 'not_going', '2023-09-01'),
(12, 111, 'private', 'maybe', '2023-06-22');

SELECT fs.user_a_id, fs.user_b_id
FROM FriendshipStatus fs
WHERE fs.status = 'not_friends'
  AND (
      SELECT COUNT(DISTINCT e1.event_id)
      FROM Events e1
      JOIN Events e2 ON e1.event_id = e2.event_id
      WHERE e1.user_id = fs.user_a_id
        AND e2.user_id = fs.user_b_id
        AND e1.event_type = 'private'
        AND e1.attendance_status IN ('going', 'maybe')
        AND e2.attendance_status IN ('going', 'maybe')
  ) >= 2
ORDER BY fs.user_a_id, fs.user_b_id;