DROP TABLE IF EXISTS Actors;
CREATE TABLE Actors (
    id INTEGER PRIMARY KEY,
    name VARCHAR(20),
    surname VARCHAR(20),
    birth_date VARCHAR(20),
    birth_time VARCHAR(30)
);
INSERT INTO Actors (name, surname, birth_date, birth_time) VALUES
('Paul', 'Walker', '12 Sep 1973', 'Hours: 19, Minutes: 10'),
('Emma', 'Wiklund', '13 Sep 1968', 'Hours: 6, Minutes: 15'),
('Scarlett', 'Johansson', '22 Nov 1984', 'Hours: 18, Minutes: 30'),
('Angelina', 'Jolie', '04 Jun 1975', 'Hours: 5, Minutes: 55'),
('Trevor', 'Duke-Moretz', '13 Sep 1986', 'Hours: 10, Minutes: 10'),
('Meryl', 'Streep', '22 Jun 1949', 'Hours: 8, Minutes: 5'),
('Tyler', 'Hoechlin', '11 Sep 1987', 'Hours: 2, Minutes: 47'),
('Tom', 'Hanks', '09 Jul 1956', 'Hours: 15, Minutes: 20'),
('Jennifer', 'Aniston', '11 Feb 1969', 'Hours: 14, Minutes: 25'),
('Andrew', 'Lincoln', '14 Sep 1973', 'Hours: 1, Minutes: 40');

SELECT
    name,
    surname,
    STRFTIME('%Y-%m-%d', SUBSTR(birth_date, 4, 3) || ' ' || SUBSTR(birth_date, 1, 2) || ' ' || SUBSTR(birth_date, 8, 4)) AS birth_date,
    TIME(
        REPLACE(REPLACE(REPLACE(birth_time, 'Hours: ', ''), 'Minutes: ', ''), ', ', ':') || ':00'
    ) AS birth_time
FROM Actors
WHERE birth_date LIKE '%Sep%';