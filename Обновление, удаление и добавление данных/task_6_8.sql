DROP TABLE IF EXISTS MorrisseySongs;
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

CREATE TABLE MorrisseySongs (
    id INT PRIMARY KEY,
    trackname VARCHAR(40),
    artist VARCHAR(40)
);

INSERT INTO MorrisseySongs
SELECT * FROM Songs WHERE artist = 'Morrissey';

DELETE FROM Songs WHERE artist = 'Morrissey';