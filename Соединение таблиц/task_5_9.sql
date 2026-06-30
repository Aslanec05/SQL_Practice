DROP TABLE IF EXISTS Sessions;
CREATE TABLE Sessions (
    id INTEGER PRIMARY KEY,
    duration INT
);
DELETE FROM Sessions;
INSERT INTO Sessions (duration) VALUES
(264), (2968), (600), (1328), (499), (1511), (57), (1754), (2596), (1716),
(794), (1822), (727), (1170), (668), (300), (138), (1204), (2607), (421),
(283), (153), (599), (2111), (899), (2736), (2239), (299), (2200), (900);

SELECT CASE
           WHEN duration < 300 THEN '[0-5)'
           WHEN duration < 600 THEN '[5-10)'
           WHEN duration < 900 THEN '[10-15)'
           ELSE '15 or more'
       END AS session_duration,
       COUNT(*) AS total
FROM Sessions
GROUP BY session_duration;