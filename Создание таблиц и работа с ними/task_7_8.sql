DROP TABLE IF EXISTS Students;
CREATE TABLE Students (
    id INTEGER PRIMARY KEY,
    fullname VARCHAR(40)
);
INSERT INTO Students (fullname) VALUES
('Peter Parker'), ('Mary Jane'), ('Gwen Stacy'),
('Harry Osborn'), ('Flash Thompson');

ALTER TABLE Students ADD COLUMN name VARCHAR(20);
ALTER TABLE Students ADD COLUMN surname VARCHAR(20);

UPDATE Students SET
    name = SUBSTR(fullname, 1, INSTR(fullname, ' ') - 1),
    surname = SUBSTR(fullname, INSTR(fullname, ' ') + 1);

ALTER TABLE Students DROP COLUMN fullname;