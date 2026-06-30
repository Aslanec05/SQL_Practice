DROP TABLE IF EXISTS Films;
CREATE TABLE Films (
    id INTEGER PRIMARY KEY,
    title VARCHAR(20),
    director VARCHAR(20),
    release_date DATE,
    duration TIME
);
INSERT INTO Films (title, director, release_date, duration) VALUES
('The Incredibles', 'Brad Bird', '2004-12-25', '1:45'),
('WALL-E', 'Andrew Stanton', '2008-07-03', '1:39'),
('Inside Out', 'Pete Docter', '2015-06-19', '1:35'),
('The Good Dinosaur', 'Peter Sohn', '2015-11-25', '1:35'),
('Ratatouille', 'Brad Bird', '2007-06-28', '1:41');

SELECT title, director, duration
FROM Films
ORDER BY duration DESC
LIMIT 2;