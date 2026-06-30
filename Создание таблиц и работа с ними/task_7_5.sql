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

ALTER TABLE Students RENAME COLUMN name TO firstname;
ALTER TABLE Students RENAME COLUMN surname TO lastname;
ALTER TABLE Students DROP COLUMN age;