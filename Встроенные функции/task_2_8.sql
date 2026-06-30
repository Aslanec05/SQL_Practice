DROP TABLE IF EXISTS Actors;
CREATE TABLE Actors (
    id INTEGER PRIMARY KEY,
    name VARCHAR(20),
    surname VARCHAR(20),
    birth_date DATE,
    birth_time TIME
);
INSERT INTO Actors (name, surname, birth_date, birth_time) VALUES
('Robbie', 'Williams', '1974-02-13', '12:10:00'),
('Tom', 'Cruise', '1990-10-11', '08:25:00'),
('Christian', 'Bale', '1990-12-11', '15:40:00'),
('Chris', 'Hemsworth', '1983-08-11', '22:00:00'),
('Meryl', 'Streep', '1949-07-20', '14:30:00'),
('Naomi', 'Campbell', '1970-05-22', '09:30:00'),
('Cate', 'Blanchett', '1969-03-21', '13:45:00'),
('Joaquin', 'Phoenix', '1990-05-14', '13:30:00'),
('Johnny', 'Depp', '1963-06-09', '11:15:00'),
('Brad', 'Pitt', '1963-07-18', '09:30:00'),
('Leonardo', 'DiCaprio', '1974-11-11', '10:45:00'),
('Will', 'Smith', '1968-09-25', '08:50:00'),
('Penelope', 'Cruz', '1956-06-14', '12:00:00'),
('Tom', 'Hanks', '1956-07-10', '12:00:00'),
('Julianne', 'Moore', '1960-01-11', '14:20:00'),
('Emma', 'Watson', '1990-04-15', '10:10:00');

SELECT
    name,
    surname,
    STRFTIME('%d %M %Y', birth_date) AS birth_date
FROM Actors
WHERE STRFTIME('%m', birth_date) IN ('05', '06', '07');