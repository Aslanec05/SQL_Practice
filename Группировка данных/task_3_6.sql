DROP TABLE IF EXISTS Directors;
CREATE TABLE Directors (
    id INTEGER PRIMARY KEY,
    name VARCHAR(20),
    surname VARCHAR(20),
    birth_date DATE
);
DELETE FROM Directors;
INSERT INTO Directors (name, surname, birth_date) VALUES
('Christopher', 'Nolan', '1970-07-30'),
('Steven', 'Spielberg', '1946-12-18'),
('Quentin', 'Tarantino', '1963-03-27'),
('Martin', 'Scorsese', '1942-11-17'),
('David', 'Fincher', '1962-08-28'),
('Ridley', 'Scott', '1937-11-30'),
('Stanley', 'Kubrick', '1928-07-26'),
('Clint', 'Eastwood', '1930-05-31'),
('James', 'Cameron', '1954-08-16'),
('Tim', 'Burton', '1958-08-25');

SELECT
    CASE
        WHEN CAST(STRFTIME('%m', birth_date) AS INT) IN (1, 2, 3) THEN 1
        WHEN CAST(STRFTIME('%m', birth_date) AS INT) IN (4, 5, 6) THEN 2
        WHEN CAST(STRFTIME('%m', birth_date) AS INT) IN (7, 8, 9) THEN 3
        ELSE 4
    END AS quarter,
    GROUP_CONCAT(name || ' ' || surname, ', ') AS directors
FROM Directors
GROUP BY quarter
HAVING COUNT(*) > 1;