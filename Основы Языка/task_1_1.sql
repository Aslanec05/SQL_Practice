DROP TABLE IF EXISTS Films;
CREATE TABLE Films (
    id INTEGER PRIMARY KEY,
    title VARCHAR(20),
    director VARCHAR(20),
    release_year INT
);
INSERT INTO Films (title, director, release_year) VALUES
('The Incredibles', 'Brad Bird', 2004),
('WALL-E', 'Andrew Stanton', 2008),
('Finding Nemo', 'Andrew Stanton', 2003),
('Up', 'Pete Docter', 2009),
('Ratatouille', 'Brad Bird', 2007);

SELECT title AS "Movie", director AS "Directed by" FROM Films;