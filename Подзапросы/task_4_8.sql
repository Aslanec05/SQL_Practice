DROP TABLE IF EXISTS Purchases;
DROP TABLE IF EXISTS Users;
DROP TABLE IF EXISTS Films;

CREATE TABLE Films (
    id INTEGER PRIMARY KEY,
    title VARCHAR(20),
    director VARCHAR(20),
    price FLOAT
);
INSERT INTO Films (title, director, price) VALUES
('Toy Story 2', 'John Lasseter', 2.99),
('WALL-E', 'Andrew Stanton', 4.99),
('Ratatouille', 'Brad Bird', 4.99),
('Up', 'Pete Docter', 4.99),
('Brave', 'Brenda Chapman', 7.99),
('Monsters University', 'Dan Scanlon', 7.99),
('Cars 2', 'John Lasseter', 7.99),
('Finding Nemo', 'Andrew Stanton', 4.99),
('Toy Story', 'John Lasseter', 2.99),
('The Incredibles', 'Brad Bird', 4.99);

CREATE TABLE Users (
    id INTEGER PRIMARY KEY,
    name VARCHAR(40),
    surname VARCHAR(40)
);
INSERT INTO Users (name, surname) VALUES
('Matt', 'Damon'),
('Edward', 'Norton'),
('Nicolas', 'Cage'),
('Ben', 'Affleck'),
('John', 'Travolta');

CREATE TABLE Purchases (
    id INTEGER PRIMARY KEY,
    film_id INT,
    user_id INT
);
DELETE FROM Purchases;
INSERT INTO Purchases (film_id, user_id) VALUES
(1, 1), (1, 3), (2, 4), (1, 2), (9, 4),
(6, 1), (5, 2), (6, 3), (7, 1), (10, 1);

SELECT u.name, u.surname, f.title AS most_expensive_film
FROM Users u
JOIN Purchases p ON u.id = p.user_id
JOIN Films f ON p.film_id = f.id
WHERE f.price = (SELECT MAX(f2.price) FROM Purchases p2 JOIN Films f2 ON p2.film_id = f2.id WHERE p2.user_id = u.id)
GROUP BY u.id
HAVING f.title = MIN(f.title)
ORDER BY f.price DESC, f.title, u.name;