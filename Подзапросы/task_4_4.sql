DROP TABLE IF EXISTS Math;
CREATE TABLE Math (
    id INTEGER PRIMARY KEY,
    name VARCHAR(20),
    surname VARCHAR(20),
    grade INT
);
DELETE FROM Math;
INSERT INTO Math (name, surname, grade) VALUES
('Flash', 'Thompson', 4),
('Peter', 'Parker', 5),
('Mary', 'Jane', 5),
('Gwen', 'Stacy', 2),
('Harry', 'Osborn', 3),
('May', 'Parker', 4),
('Miles', 'Morales', 2),
('John', 'Jameson', 1),
('Norman', 'Osborn', 2),
('Ben', 'Parker', 3);

SELECT name, surname
FROM Math
WHERE surname IN (SELECT surname FROM Math GROUP BY surname HAVING COUNT(*) > 1)
ORDER BY surname, name;