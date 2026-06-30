DROP TABLE IF EXISTS AdImpressions;
CREATE TABLE AdImpressions (
    ad_id INT,
    event_type ENUM ('impression', 'click'),
    time_stamp DATETIME
);
INSERT INTO AdImpressions (ad_id, event_type, time_stamp) VALUES
(123, 'impression', '2022-03-20 14:15:00'),
(123, 'click', '2023-01-05 10:00:00'),
(123, 'impression', '2024-05-20 12:00:00'),
(124, 'impression', '2022-04-25 15:00:00'),
(124, 'impression', '2024-08-05 15:00:00'),
(124, 'impression', '2024-03-10 10:30:00'),
(124, 'impression', '2022-08-15 19:15:00'),
(124, 'click', '2024-01-01 21:00:00'),
(125, 'impression', '2022-05-30 16:20:00'),
(125, 'click', '2024-04-15 11:15:00'),
(126, 'impression', '2022-11-30 22:30:00'),
(127, 'impression', '2023-05-25 14:20:00'),
(127, 'impression', '2022-09-20 20:00:00'),
(127, 'click', '2024-07-30 14:15:00'),
(127, 'click', '2024-07-30 14:15:00'),
(127, 'impression', '2023-10-15 18:00:00'),
(127, 'impression', '2023-10-15 18:00:00'),
(127, 'impression', '2024-02-05 22:45:00'),
(128, 'impression', '2024-06-25 13:30:00'),
(128, 'impression', '2023-12-25 20:15:00'),
(128, 'click', '2023-03-15 12:45:00'),
(128, 'impression', '2023-02-10 11:15:00'),
(128, 'click', '2023-08-05 16:30:00'),
(128, 'click', '2023-11-20 19:30:00'),
(129, 'impression', '2022-07-10 18:45:00'),
(129, 'impression', '2022-10-25 21:20:00'),
(130, 'click', '2022-06-05 17:30:00'),
(130, 'impression', '2023-04-20 13:30:00'),
(130, 'impression', '2023-06-30 15:45:00'),
(131, 'click', '2022-01-10 12:30:00'),
(131, 'impression', '2023-09-10 17:15:00'),
(131, 'impression', '2023-09-10 17:15:00'),
(131, 'impression', '2023-09-10 17:15:00');

SELECT ad_id,
       ROUND(
           SUM(CASE WHEN event_type = 'click' THEN 1 ELSE 0 END) * 100.0 /
           SUM(CASE WHEN event_type = 'impression' THEN 1 ELSE 0 END),
           2
       ) AS efficiency_coefficient
FROM AdImpressions
GROUP BY ad_id;