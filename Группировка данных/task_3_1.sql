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
('Christopher', 'Nolan', 'England', 100),
('Steven', 'Spielberg', 'USA', 79),
('Quentin', 'Tarantino', 'USA', 95),
('Martin', 'Scorsese', 'USA', 68),
('David', 'Fincher', 'USA', 99),
('Ridley', 'Scott', 'England', 54),
('Stanley', 'Kubrick', 'USA', 9),
('Clint', 'Eastwood', 'USA', 74),
('James', 'Cameron', 'Canada', 8),
('Tim', 'Burton', 'USA', 41);

SELECT MIN(rating) AS min_rating, MAX(rating) AS max_rating
FROM Directors
WHERE country = 'USA';