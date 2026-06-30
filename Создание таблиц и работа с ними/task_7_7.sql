DROP TABLE IF EXISTS Students;
CREATE TABLE Students (
    id INTEGER PRIMARY KEY,
    name VARCHAR(20),
    surname VARCHAR(20),
    age INT
);
INSERT INTO Students (name, surname, age) VALUES
('Peter', 'Parker', 15),
('Mary', 'Jane', 15),
('Gwen', 'Stacy', 16),
('Harry', 'Osborn', 16),
('Flash', 'Thompson', 15);

CREATE TABLE Students_new (
    id INTEGER PRIMARY KEY,
    name VARCHAR(20) NOT NULL CHECK (LENGTH(name) >= 2),
    surname VARCHAR(20) NOT NULL CHECK (LENGTH(surname) >= 2),
    age INT CHECK (age > 0)
);
INSERT INTO Students_new SELECT * FROM Students;
DROP TABLE Students;
ALTER TABLE Students_new RENAME TO Students;