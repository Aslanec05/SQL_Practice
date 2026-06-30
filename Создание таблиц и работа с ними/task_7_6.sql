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
    name VARCHAR(20) NOT NULL,
    surname VARCHAR(20) NOT NULL,
    age INT,
    PRIMARY KEY (name, surname)
);
INSERT INTO Students_new SELECT name, surname, age FROM Students;
DROP TABLE Students;
ALTER TABLE Students_new RENAME TO Students;