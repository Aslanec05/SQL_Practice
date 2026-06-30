DROP TABLE IF EXISTS Math;
CREATE TABLE Math (
    id INTEGER PRIMARY KEY,
    name VARCHAR(20),
    surname VARCHAR(20),
    grade INT
);
DELETE FROM Math;
INSERT INTO Math (name, surname, grade) VALUES
('Flash', 'Thompson', 2),
('Peter', 'Parker', 2),
('Mary', 'Jane', 3),
('Gwen', 'Stacy', 2),
('Harry', 'Osborn', 3),
('May', 'Parker', 4),
('Miles', 'Morales', 2),
('John', 'Jameson', 1),
('Norman', 'Osborn', 5),
('Ben', 'Parker', 3);

SELECT name, surname, grade
FROM Math AS m
WHERE grade > (SELECT AVG(grade) FROM Math WHERE id < m.id)
ORDER BY grade, name;