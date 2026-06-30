DROP TABLE IF EXISTS Directors;
CREATE TABLE Directors (
    id INTEGER PRIMARY KEY,
    name VARCHAR(40),
    surname VARCHAR(40),
    country VARCHAR(40),
    rating INT
);
DELETE FROM Directors;
INSERT INTO Directors (name, surname, country, rating) VALUES
('Christopher', 'Nolan', 'England', 90),
('Steven', 'Spielberg', 'USA', 79),
('Quentin', 'Tarantino', 'USA', 95),
('Michael', 'Fox', 'Canada', 60),
('Martin', 'Scorsese', 'USA', 68),
('Salma', 'Hayek', 'Mexico', 100),
('David', 'Fincher', 'USA', 100),
('Ridley', 'Scott', 'England', 54),
('Stanley', 'Kubrick', 'USA', 9),
('Mike', 'Myers', 'Canada', 65),
('Clint', 'Eastwood', 'USA', 74),
('Ryan', 'Reynolds', 'Canada', 55),
('James', 'Cameron', 'Canada', 22),
('Tim', 'Burton', 'USA', 41);

SELECT country, AVG(rating) AS avg_rating
FROM Directors
WHERE rating > 30 AND rating < 70
GROUP BY country
HAVING AVG(rating) < 60
ORDER BY avg_rating;