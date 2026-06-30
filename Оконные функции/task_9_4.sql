DROP TABLE IF EXISTS Directors;
CREATE TABLE Directors (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(40),
    country VARCHAR(40),
    rating INT
);
DELETE FROM Directors;
INSERT INTO Directors (full_name, country, rating) VALUES
('Christopher Nolan', 'England', 90),
('Steven Spielberg', 'USA', 79),
('Quentin Tarantino', 'USA', 100),
('Martin Scorsese', 'USA', 41),
('David Fincher', 'USA', 100),
('Ridley Scott', 'England', 54),
('Stanley Kubrick', 'USA', 79),
('Clint Eastwood', 'USA', 74),
('James Cameron', 'Canada', 8);

SELECT NTILE(3) OVER (ORDER BY id) AS group_number,
       AVG(rating) AS avg_rating
FROM Directors
GROUP BY group_number
ORDER BY group_number DESC;