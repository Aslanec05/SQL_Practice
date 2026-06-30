DROP TABLE IF EXISTS Films;
CREATE TABLE Films (
    id INTEGER PRIMARY KEY,
    title VARCHAR(20),
    director VARCHAR(20),
    release_year INT,
    running_time INT
);
INSERT INTO Films (title, director, release_year, running_time) VALUES
('Toy Story 2', NULL, 1999, 93),
('WALL-E', 'Andrew Stanton', 2008, 104),
('Ratatouille', 'Brad Bird', 2007, 115),
('Up', NULL, 2009, 101),
('Brave', 'Brenda Chapman', 2012, 102),
('Monsters University', 'Dan Scanlon', 2013, 110),
('Cars 2', 'John Lasseter', 2011, 120),
('Finding Nemo', 'Andrew Stanton', 2003, 107),
('Toy Story', NULL, 1995, 81),
('The Incredibles', NULL, 2004, 116);

SELECT title AS "Movie", director AS "Directed by"
FROM Films
WHERE director IS NOT NULL
ORDER BY "Directed by", "Movie";