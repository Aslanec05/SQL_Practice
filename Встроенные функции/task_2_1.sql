DROP TABLE IF EXISTS Directors;
CREATE TABLE Directors (
    id INTEGER PRIMARY KEY,
    name VARCHAR(40),
    surname VARCHAR(40),
    country VARCHAR(40)
);
INSERT INTO Directors (name, surname, country) VALUES
('christopher', 'nolan', 'England'),
('Steven', 'Spielberg', 'USA'),
('Quentin', 'tarantino', 'USA'),
('Martin', 'Scorsese', 'USA'),
('David', 'Fincher', 'USA'),
('ridley', 'Scott', 'England'),
('stanley', 'Kubrick', 'USA'),
('Clint', 'Eastwood', 'USA'),
('James', 'cameron', 'Canada'),
('tim', 'burton', 'USA');

SELECT name, surname
FROM Directors
WHERE name = LOWER(name) OR surname = LOWER(surname)
ORDER BY name;