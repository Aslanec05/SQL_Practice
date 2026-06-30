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

INSERT INTO Songs (id, trackname, artist) VALUES
((SELECT MAX(id) + 1 FROM Songs), 'Running up That Hill', 'Kate Bush'),
((SELECT MAX(id) + 2 FROM Songs), 'Thrill', 'The Sounds'),
((SELECT MAX(id) + 3 FROM Songs), 'Keep Yourself Alive', 'Queen');