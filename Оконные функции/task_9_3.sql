DROP TABLE IF EXISTS Films;
CREATE TABLE Films (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(20),
    director VARCHAR(20),
    release_year INT
);
INSERT INTO Films (title, director, release_year) VALUES
('Toy Story 2', 'John Lasseter', 1999),
('WALL-E', 'Andrew Stanton', 2008),
('Ratatouille', 'Brad Bird', 2007),
('Up', 'Pete Docter', 2009),
('Brave', 'Brenda Chapman', 2012),
('Monsters University', 'Dan Scanlon', 2013),
('Cars 2', 'John Lasseter', 2011),
('Finding Nemo', 'Andrew Stanton', 2003),
('Toy Story', 'John Lasseter', 1995),
('The Incredibles', 'Brad Bird', 2004);

SELECT DENSE_RANK() OVER (ORDER BY COUNT(*) DESC) AS place,
       director,
       COUNT(*) AS number_of_films
FROM Films
GROUP BY director
ORDER BY place, director;