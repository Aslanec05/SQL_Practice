CREATE TABLE Students (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(20) NOT NULL CHECK (name != ''),
    surname VARCHAR(20) NOT NULL CHECK (surname != '')
);

CREATE TABLE Classes (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(20) NOT NULL CHECK (name != '')
);

CREATE TABLE Grades (
    student_id INT NOT NULL,
    class_id INT NOT NULL,
    grade INT NOT NULL CHECK (grade BETWEEN 1 AND 5),
    PRIMARY KEY (student_id, class_id),
    FOREIGN KEY (student_id) REFERENCES Students(id) ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (class_id) REFERENCES Classes(id) ON UPDATE CASCADE ON DELETE CASCADE
);