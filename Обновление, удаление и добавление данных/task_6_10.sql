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
INSERT INTO NewSongs (id, trackname, artist) VALUES
(1, 'Thrill', 'The Sounds'),
(2, 'Painted By Numbers', 'The Sounds'),
(3, 'Let Me Kiss You', 'Morrissey');

INSERT INTO NewSongs (id, trackname, artist)
SELECT (SELECT MAX(id) FROM NewSongs) + ROW_NUMBER() OVER (ORDER BY id),
       trackname,
       artist
FROM Songs;