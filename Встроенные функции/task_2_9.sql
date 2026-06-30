DROP TABLE IF EXISTS Actors;
CREATE TABLE Actors (
    id INTEGER PRIMARY KEY,
    name VARCHAR(20),
    surname VARCHAR(20),
    birth_date DATE
);
INSERT INTO Actors (name, surname, birth_date) VALUES
('Paul', 'Walker', '1973-09-12'),
('Emma', 'Wiklund', '1968-09-13'),
('Scarlett', 'Johansson', '1984-11-22'),
('Angelina', 'Jolie', '1975-06-04'),
('Trevor', 'Duke-Moretz', '1986-09-13'),
('Meryl', 'Streep', '1949-06-22'),
('Tyler', 'Hoechlin', '1987-09-11'),
('Tom', 'Hanks', '1956-07-09'),
('Jennifer', 'Aniston', '1969-02-11'),
('Andrew', 'Lincoln', '1973-09-14');

SELECT
    name,
    surname,
    CAST(STRFTIME('%Y', 'now') - STRFTIME('%Y', birth_date) AS INT) AS age
FROM Actors
ORDER BY age DESC;