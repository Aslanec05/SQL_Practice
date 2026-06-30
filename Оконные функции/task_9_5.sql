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
('James Cameron', 'Canada', 8),
('Tim Burton', 'USA', 100);

SELECT CONCAT(d1.full_name, ', ', d2.full_name) AS pair,
       IF(d1.country = d2.country, 'yes', 'no') AS from_same_country
FROM (
    SELECT id, full_name, country,
           NTILE(5) OVER (ORDER BY id) AS pair_num,
           ROW_NUMBER() OVER (PARTITION BY NTILE(5) OVER (ORDER BY id) ORDER BY id) AS rn
    FROM Directors
) d1
JOIN (
    SELECT id, full_name, country,
           NTILE(5) OVER (ORDER BY id) AS pair_num,
           ROW_NUMBER() OVER (PARTITION BY NTILE(5) OVER (ORDER BY id) ORDER BY id) AS rn
    FROM Directors
) d2 ON d1.pair_num = d2.pair_num AND d1.rn = 1 AND d2.rn = 2;