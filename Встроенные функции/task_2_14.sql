DROP TABLE IF EXISTS Results;
CREATE TABLE Results (
    id INTEGER PRIMARY KEY,
    name VARCHAR(50),
    surname VARCHAR(50),
    time TIME
);
INSERT INTO Results (name, surname, time) VALUES
('Joel', 'Miller', '02:21:00'),
('Arthur', 'Morgan', '00:10:00'),
('Leonhard', 'Euler', '00:59:00'),
('Alan', 'Wake', '00:32:00'),
('Alyx', 'Vance', '00:16:00'),
('Jill', 'Valentine', '00:44:00'),
('Isaac', 'Clarke', '01:01:00'),
('Gordon', 'Freeman', '00:17:00'),
('Alan', 'Turing', '00:31:00'),
('Stephen', 'Hawking', '00:23:00'),
('Ryu', 'Hayabusa', '00:41:00'),
('Johnny', 'Silverhand', '00:11:00'),
('Samus', 'Aran', '00:29:00'),
('Nathan', 'Drake', '00:54:00'),
('Erwin', 'Schrodinger', '00:30:00'),
('Max', 'Payne', '01:00:00'),
('Tom', 'Nook', '00:12:00');

SELECT
    name,
    surname,
    CASE
        WHEN STRFTIME('%H', time) = '00' AND STRFTIME('%M', time) <= '30' THEN 100
        WHEN STRFTIME('%H', time) = '00' THEN 100 - (CAST(STRFTIME('%M', time) AS INT) - 30)
        ELSE 0
    END AS score
FROM Results
ORDER BY score DESC, name, surname;