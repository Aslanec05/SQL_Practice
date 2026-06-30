CREATE TABLE Students (
    id INT NOT NULL,
    name VARCHAR(20) NOT NULL CHECK (name != ''),
    surname VARCHAR(20) NOT NULL CHECK (surname != ''),
    age INT DEFAULT 18 CHECK (age >= 18),
    date_of_receipt DATE DEFAULT (CURRENT_DATE) CHECK (date_of_receipt >= '2023-09-01'),
    phone_number VARCHAR(20) CHECK (
        phone_number GLOB '7 ([0-9][0-9][0-9]) [0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]' OR
        phone_number GLOB '8 ([0-9][0-9][0-9]) [0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]'
    ),
    PRIMARY KEY (id)
);