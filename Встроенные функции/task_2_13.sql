DROP TABLE IF EXISTS Math;
CREATE TABLE Math (
    id INTEGER PRIMARY KEY,
    name VARCHAR(20),
    surname VARCHAR(20),
    grade VARCHAR(20)
);
INSERT INTO Math (name, surname, grade) VALUES
('Flash', 'Thompson', 'D'),
('Peter', 'Parker', 'A'),
('Mary', 'Jane', 'D'),
('Gwen', 'Stacy', 'B'),
('Harry', 'Osborn', 'A'),
('Ben', 'Reilly', 'E'),
('Miles', 'Morales', 'A'),
('John', 'Jameson', 'E'),
('Curtis', 'Connors', 'B'),
('Edward', 'Brock', 'C');

SELECT
    name,
    surname,
    CASE
        WHEN grade IN ('A', 'B') THEN 'Great'
        WHEN grade = 'C' THEN 'Well'
        WHEN grade IN ('D', 'E') THEN 'Bad'
    END AS result
FROM Math
ORDER BY grade, name;