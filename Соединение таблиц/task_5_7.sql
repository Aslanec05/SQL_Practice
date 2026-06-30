DROP TABLE IF EXISTS Ranks;
DROP TABLE IF EXISTS Suits;

CREATE TABLE Suits (
    suit VARCHAR(10),
    priority INT
);
INSERT INTO Suits (suit, priority) VALUES
('Spades', 1), ('Clubs', 2), ('Diamonds', 3), ('Hearts', 4);

CREATE TABLE Ranks (
    rankvalue VARCHAR(10),
    priority INT
);
INSERT INTO Ranks (rankvalue, priority) VALUES
('2',1), ('3',2), ('4',3), ('5',4), ('6',5), ('7',6),
('8',7), ('9',8), ('10',9), ('Jack',10), ('Queen',11),
('King',12), ('Ace',13);

SELECT s.suit, r.rankvalue
FROM Suits s, Ranks r
ORDER BY s.priority, r.priority;