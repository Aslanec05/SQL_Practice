DROP TABLE IF EXISTS Directors;
CREATE TABLE Directors (
    id INTEGER PRIMARY KEY,
    name VARCHAR(40),
    surname VARCHAR(40),
    email VARCHAR(40)
);
DELETE FROM Directors;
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
    SUBSTR(email, INSTR(email, '@') + 1) AS domain,
    GROUP_CONCAT(SUBSTR(email, 1, INSTR(email, '@') - 1), ', ') AS users
FROM Directors
GROUP BY domain
ORDER BY domain;