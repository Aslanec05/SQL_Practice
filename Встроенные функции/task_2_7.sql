DROP TABLE IF EXISTS Staff;
CREATE TABLE Staff (
    id INTEGER PRIMARY KEY,
    name VARCHAR(20),
    surname VARCHAR(20),
    hire_date DATE,
    salary INT
);
INSERT INTO Staff (name, surname, hire_date, salary) VALUES
('Larry', 'Page', '1998-07-09', 100000),
('Sergey', 'Brin', '2019-11-16', 110000),
('Sundar', 'Pichai', '2009-11-09', 130000),
('Ruth', 'Porat', '2005-11-26', 90000),
('Sundar', 'Nadella', '1995-01-08', 125000),
('Jeff', 'Bezos', '2003-05-11', 85000),
('Marissa', 'Mayer', '2007-09-24', 95000),
('Susan', 'Wojcicki', '1988-05-03', 120000),
('Eric', 'Schmidt', '1991-11-17', 115000),
('Sheryl', 'Sandberg', '2012-07-19', 90000);

SELECT CONCAT(name, ' ', surname) AS staffer
FROM Staff
WHERE JULIANDAY(LAST_DAY(hire_date)) - JULIANDAY(hire_date) + 1 < 15
ORDER BY staffer;