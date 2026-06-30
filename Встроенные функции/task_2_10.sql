DROP TABLE IF EXISTS Rental;
CREATE TABLE Rental (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    car_brand VARCHAR(255),
    rent_start DATETIME,
    rent_end DATETIME
);
INSERT INTO Rental (id, name, car_brand, rent_start, rent_end) VALUES
(1, 'John', 'BMW', '2023-10-23 12:30:00', '2023-10-23 18:00:00'),
(2, 'Alice', 'Honda', '2023-10-23 10:00:00', '2023-10-23 14:30:00'),
(3, 'Bob', 'Audi', '2023-10-24 14:30:00', '2023-10-24 17:00:00'),
(4, 'Charlie', 'BMW', '2023-10-25 08:45:00', '2023-10-25 12:30:00'),
(5, 'Dave', 'Honda', '2023-10-26 15:30:00', '2023-10-26 20:15:00'),
(6, 'Emily', 'Audi', '2023-10-26 09:00:00', '2023-10-26 15:45:00'),
(7, 'Frank', 'Mercedes', '2023-10-27 11:15:00', '2023-11-27 17:00:00'),
(8, 'Grace', 'Honda', '2023-10-28 08:00:00', '2023-10-28 13:45:00'),
(9, 'Hank', 'Audi', '2023-10-28 13:30:00', '2023-10-28 18:45:00'),
(10, 'Irene', 'BMW', '2023-10-29 14:00:00', '2023-10-29 19:30:00'),
(11, 'Jack', 'Honda', '2023-10-30 07:45:00', '2023-10-30 12:15:00'),
(12, 'Kate', 'BMW', '2023-10-31 16:30:00', '2023-10-31 21:00:00'),
(13, 'Lucas', 'Audi', '2023-11-01 10:15:00', '2023-11-01 14:45:00'),
(14, 'Mary', 'Mercedes', '2023-11-02 13:00:00', '2023-11-02 17:30:00'),
(15, 'Nina', 'BMW', '2023-11-03 09:30:00', '2023-11-03 14:00:00');

SELECT
    name,
    TIME(rent_end - rent_start) AS rent_time,
    CAST(STRFTIME('%H', rent_end - rent_start) AS INT) * 10 || '€' AS rent_amount
FROM Rental
WHERE car_brand = 'BMW'
ORDER BY rent_time, name;