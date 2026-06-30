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
    grade VARCHAR(20)
);
INSERT INTO Grades (student_id, class_id, grade) VALUES
(3, 3, 'A'), (1, 1, 'D'), (3, 1, 'B'),
(1, 2, 'A'), (2, 1, 'C'), (2, 2, 'B'),
(1, 3, 'E'), (2, 3, 'C'), (3, 2, 'A');

UPDATE Grades
SET grade = CASE grade
    WHEN 'A' THEN 'Great'
    WHEN 'B' THEN 'Great'
    WHEN 'C' THEN 'Well'
    WHEN 'D' THEN 'Bad'
    WHEN 'E' THEN 'Bad'
END;