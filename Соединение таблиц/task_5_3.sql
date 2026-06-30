DROP TABLE IF EXISTS Employees;
CREATE TABLE Employees (
    id INTEGER PRIMARY KEY,
    name VARCHAR(50),
    salary DECIMAL(10, 2),
    manager_id INT
);
DELETE FROM Employees;
INSERT INTO Employees (name, salary, manager_id) VALUES
('John', 50000.00, NULL),
('Jane', 21000.00, 1),
('Michael', 48000.00, 1),
('Emily', 15000.00, NULL),
('Sophia', 49000.00, NULL),
('Oliver', 48000.00, 4),
('Emma', 15000.00, NULL),
('Liam', 30000.00, NULL),
('Ava', 11000.00, 5),
('Lucas', 45000.00, 6),
('Mila', 47000.00, NULL),
('Ethan', 46000.00, 8),
('Isabella', 49000.00, 9),
('Noah', 48000.00, 12),
('Sophia', 15000.00, NULL),
('Logan', 30000.00, NULL),
('Olivia', 44000.00, 16),
('Aiden', 45000.00, 17),
('Chloe', 46000.00, 5);

SELECT e.name
FROM Employees e
JOIN Employees m ON e.manager_id = m.id
WHERE e.salary > m.salary;