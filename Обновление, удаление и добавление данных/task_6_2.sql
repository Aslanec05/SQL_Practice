DROP TABLE IF EXISTS Grades;
DROP TABLE IF EXISTS Classes;
DROP TABLE IF EXISTS Students;

CREATE TABLE Students (
    id INTEGER PRIMARY KEY,
    student VARCHAR(40)
);
INSERT INTO Students (student) VALUES
('Peter Parker'), ('Mary Jane'), ('Gwen Stacy');

CREATE TABLE Classes (
    id INTEGER PRIMARY KEY,
    name VARCHAR(20)
);
INSERT INTO Classes (name) VALUES
('Math'), ('Chemistry'), ('Biology');

CREATE TABLE Grades (
    student_id INT,
    class_id INT,
    grade INT
);
INSERT INTO Grades (student_id, class_id, grade) VALUES
(1, 3, 3), (1, 1, 3), (3, 1, 4),
(1, 2, 4), (2, 1, 3), (2, 2, 4),
(1, 3, 5), (2, 3, 3), (3, 2, 5);

UPDATE Grades
SET grade = 5
WHERE student_id = (SELECT id FROM Students WHERE student = 'Peter Parker');