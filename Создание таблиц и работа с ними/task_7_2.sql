CREATE TABLE Students (
    id INT NOT NULL,
    name VARCHAR(20) NOT NULL CHECK (name != ''),
    surname VARCHAR(20) NOT NULL CHECK (surname != ''),
    age INT DEFAULT 18 CHECK (age >= 18),
    date_of_receipt DATE DEFAULT (CURRENT_DATE) CHECK (date_of_receipt >= '2023-09-01'),
    PRIMARY KEY (id)
);