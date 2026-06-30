DROP TABLE IF EXISTS Films;
CREATE TABLE Films (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(50),
    director VARCHAR(50),
    release_year INT
);
DELETE FROM Films;
INSERT INTO Films (title, director, release_year) VALUES
('The Incredibles', 'Brad Bird', 2004),
('WALL-E', 'Andrew Stanton', 2008),
('Ratatouille', 'Brad Bird', 2007),
('Up', 'Pete Docter', 2009),
('The Incredibles', 'Brad Bird', 2004),
('Monsters University', 'Dan Scanlon', 2013),
('Cars 2', 'John Lasseter', 2011),
('WALL-E', 'Andrew Stanton', 2008),
('Up', 'Pete Docter', 2009),
('The Incredibles', 'Brad Bird', 2004);

SELECT ROW_NUMBER() OVER (ORDER BY release_year) AS num,
       title, director, release_year
FROM (SELECT DISTINCT title, director, release_year FROM Films) t
ORDER BY num DESC;