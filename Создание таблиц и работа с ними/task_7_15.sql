DROP TABLE IF EXISTS Students;
CREATE TABLE Students (
    id INTEGER PRIMARY KEY,
    name VARCHAR(60),
    group_id INT
);
DELETE FROM Students;
INSERT INTO Students (name, group_id) VALUES
('Alice', 101), ('Bob', 102), ('Charlie', 101), ('David', 103),
('Eva', 102), ('Frank', 104), ('Grace', 101), ('Hannah', 105),
('Ivy', 103), ('Jack', 102), ('Kate', 104), ('Liam', 105),
('Mia', 101), ('Noah', 103), ('Olivia', 102), ('Peter', 102),
('Quinn', 101), ('Riley', 104), ('Sophia', 103), ('Thomas', 102);

CREATE VIEW NoMinMaxStudents AS
SELECT group_id
FROM Students
GROUP BY group_id
HAVING COUNT(*) > (SELECT MIN(cnt) FROM (SELECT COUNT(*) AS cnt FROM Students GROUP BY group_id))
   AND COUNT(*) < (SELECT MAX(cnt) FROM (SELECT COUNT(*) AS cnt FROM Students GROUP BY group_id));