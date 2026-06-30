DROP TABLE IF EXISTS Directors;
CREATE TABLE Directors (
    id INTEGER PRIMARY KEY,
    name VARCHAR(40),
    surname VARCHAR(40),
    email VARCHAR(40)
);
INSERT INTO Directors (name, surname, email) VALUES
('Christopher', 'Nolan', 'chris@gmail.com'),
('Steven', 'Spielberg', 'sspil@outlook.com'),
('Quentin', 'Tarantino', 'queen@gmail.com'),
('Martin', 'Scorsese', 'martins@outlook.com'),
('David', 'Fincher', 'dfincher@outlook.com'),
('Ridley', 'Scott', 'riddler@gmail.com'),
('Stanley', 'Kubrick', 'bigstan@icloud.com'),
('Clint', 'Eastwood', 'cowboy@yahoo.com'),
('James', 'Cameron', 'jamesava@yahoo.com'),
('Tim', 'Burton', 'timmy@icloud.com');

SELECT
    CONCAT(LEFT(name, 1), REPEAT('*', LENGTH(name) - 1)) AS name,
    CONCAT(LEFT(surname, 1), REPEAT('*', LENGTH(surname) - 1)) AS surname
FROM Directors
ORDER BY LEFT(name, 1), LEFT(surname, 1);