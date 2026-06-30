DROP TABLE IF EXISTS Films;
CREATE TABLE Films (
    id INTEGER PRIMARY KEY,
    title VARCHAR(40),
    director VARCHAR(20),
    running_time INT
);
DELETE FROM Films;
INSERT INTO Films (title, director, running_time) VALUES
('Toy Story 3', 'Lee Unkrich', 115),
('Monsters University', 'Dan Scanlon', 104),
('Toy Story 2', 'John Lasseter', 92),
('WALL-E', 'Andrew Stanton', 97),
('Ratatouille', 'Brad Bird', 111),
('Up', 'Pete Docter', 96),
('Brave', 'Brenda Chapman', 92),
('Finding Nemo', 'Andrew Stanton', 100),
('Toy Story', 'John Lasseter', 92),
('The Incredibles', 'Brad Bird', 115);

SELECT
    COUNT(*) FILTER (WHERE running_time = (SELECT MIN(running_time) FROM Films)) AS shortest_films,
    COUNT(*) FILTER (WHERE running_time = (SELECT MAX(running_time) FROM Films)) AS longest_films
FROM Films;