DROP TABLE IF EXISTS Films;
CREATE TABLE Films (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(20),
    director VARCHAR(20),
    release_year INT
);
INSERT INTO Films (title, director, release_year) VALUES
('Toy Story 2', 'John Lasseter', NULL),
('WALL-E', 'Andrew Stanton', 2008),
('Ratatouille', 'Brad Bird', NULL),
('Up', 'Pete Docter', 2009),
('Brave', 'Brenda Chapman', NULL),
('Monsters University', 'Dan Scanlon', 2013),
('Cars 2', 'John Lasseter', 2011),
('Finding Nemo', 'Andrew Stanton', 2003),
('Toy Story', 'John Lasseter', NULL),
('The Incredibles', 'Brad Bird', NULL);

SELECT title, director,
       (SELECT COUNT(*) FROM Films WHERE release_year IS NULL) -
       (CASE WHEN release_year IS NULL THEN 1 ELSE 0 END) AS other_films_without_release_year
FROM Films;