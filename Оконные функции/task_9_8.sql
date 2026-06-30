DROP TABLE IF EXISTS Films;
CREATE TABLE Films (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(20),
    director VARCHAR(20),
    release_year INT,
    rating INT
);
INSERT INTO Films (title, director, release_year, rating) VALUES
('Toy Story 2', 'John Lasseter', 1999, 99),
('WALL-E', 'Andrew Stanton', 2008, 100),
('Ratatouille', 'Brad Bird', 2007, 87),
('Up', 'Pete Docter', 2009, 100),
('Brave', 'Brenda Chapman', 2012, 50),
('Monsters University', 'Dan Scanlon', 2013, 65),
('Cars 2', 'John Lasseter', 2011, 90),
('Finding Nemo', 'Andrew Stanton', 2003, 50),
('Toy Story', 'John Lasseter', 1995, 78),
('The Incredibles', 'Brad Bird', 2004, 81);

SELECT title, rating,
       CONCAT(ROUND((rating - (SELECT MIN(rating) FROM Films)) * 100.0 /
              (SELECT MIN(rating) FROM Films)), '%') AS better_than_low_rated_film
FROM Films
ORDER BY rating DESC;