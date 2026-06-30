DROP TABLE IF EXISTS Salaries;
CREATE TABLE Salaries (
    company_id INT,
    employee_id INT,
    employee_name VARCHAR(20),
    salary INT
);
DELETE FROM Salaries;
INSERT INTO Salaries (company_id, employee_id, employee_name, salary) VALUES
(2, 19, 'Corey', 467), (2, 13, 'Kayla', 8005), (2, 3, 'Michael', 8009),
(3, 2, 'Wayne', 11275), (3, 4, 'Scott', 5582),
(4, 18, 'Tina', 902), (4, 15, 'Suzanne', 803),
(7, 17, 'Kayla', 10000), (7, 5, 'Larry', 811), (7, 3, 'Hector', 8952),
(9, 20, 'Gina', 555), (9, 14, 'Veronica', 949), (9, 7, 'Nathaniel', 757),
(9, 9, 'Frank', 999), (9, 10, 'Stephen', 829),
(10, 7, 'Jacqueline', 11831),
(11, 15, 'Matthew', 9942), (11, 4, 'Derek', 11059),
(13, 11, 'Alicia', 831), (13, 8, 'Michael', 2644), (13, 17, 'Kristie', 2207),
(14, 12, 'Alyssa', 947), (14, 9, 'Alex', 2982),
(16, 10, 'Mark', 1000), (16, 19, 'Kelly', 845),
(17, 13, 'Dustin', 423), (17, 12, 'Cheyenne', 13965),
(18, 10, 'Steven', 6226),
(19, 16, 'Valerie', 8188),
(20, 3, 'Phillip', 12080);

WITH tax AS (
    SELECT company_id,
           CASE
               WHEN MAX(salary) < 1000 THEN 0
               WHEN MAX(salary) <= 10000 THEN 24
               ELSE 49
           END AS rate
    FROM Salaries
    GROUP BY company_id
)
SELECT s.employee_id AS id, s.employee_name AS name,
       ROUND(s.salary * (100 - t.rate) / 100.0) AS salary
FROM Salaries s
JOIN tax t ON s.company_id = t.company_id;