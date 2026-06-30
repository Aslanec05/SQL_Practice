DROP TABLE IF EXISTS NewSongs;
DROP TABLE IF EXISTS Songs;

CREATE TABLE Songs (
    id INT PRIMARY KEY,
    trackname VARCHAR(40),
    artist VARCHAR(40)
);
INSERT INTO Songs (id, trackname, artist) VALUES
(1, 'Crazy on You', 'Heart'),
(2, 'My Lover', 'The Sounds'),
(3, 'Spent the Day in Bed', 'Morrissey'),
(4, 'Bigmouth Strikes Again', 'The Smiths'),
(5, 'Everyday is Like Sunday', 'Morrissey');

CREATE TABLE NewSongs (
    id INT PRIMARY KEY,
    trackname VARCHAR(40),
    artist VARCHAR(40)
);

INSERT INTO NewSongs
SELECT * FROM Songs WHERE id = (SELECT MIN(id) FROM Songs);

INSERT INTO NewSongs
SELECT * FROM Songs WHERE id = (SELECT MAX(id) FROM Songs);