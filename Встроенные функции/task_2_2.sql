DROP TABLE IF EXISTS Palindromes;
CREATE TABLE Palindromes (
    id INTEGER PRIMARY KEY,
    english VARCHAR(40),
    russian VARCHAR(40)
);
INSERT INTO Palindromes (english, russian) VALUES
('hut', 'шалаш'),
('rotor', 'ротор'),
('tenet', 'принцип'),
('radar', 'радар'),
('flood', 'потоп'),
('level', 'уровень'),
('madam', 'мадам'),
('deed', 'поступок'),
('it', 'оно'),
('kayak', 'каяк');

SELECT REPEAT(english, LENGTH(english)) AS english
FROM Palindromes
WHERE english = REVERSE(english) AND russian != REVERSE(russian);