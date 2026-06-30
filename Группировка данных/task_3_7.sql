DROP TABLE IF EXISTS Actions;
CREATE TABLE Actions (
    task_id INTEGER PRIMARY KEY,
    user_id INT,
    submit_date DATE
);
DELETE FROM Actions;
INSERT INTO Actions (user_id, submit_date) VALUES
(7, '2023-01-10'),
(2, '2023-01-11'),
(3, '2023-01-15'),
(4, '2023-01-17'),
(5, '2023-01-20'),
(4, '2023-01-22'),
(7, '2023-01-23'),
(6, '2023-01-25'),
(9, '2023-01-28'),
(2, '2023-01-30'),
(4, '2023-02-02'),
(4, '2023-02-05'),
(1, '2023-02-08'),
(5, '2023-02-10'),
(3, '2023-02-13'),
(4, '2023-02-15'),
(5, '2023-02-18'),
(1, '2023-02-20'),
(3, '2023-02-23'),
(4, '2023-02-25');

SELECT
    SUM(CASE WHEN STRFTIME('%w', submit_date) IN ('0', '6') THEN 1 ELSE 0 END) AS weekend_count,
    SUM(CASE WHEN STRFTIME('%w', submit_date) NOT IN ('0', '6') THEN 1 ELSE 0 END) AS working_count
FROM Actions;