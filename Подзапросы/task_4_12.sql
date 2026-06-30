DROP TABLE IF EXISTS SaintPetersburg;
DROP TABLE IF EXISTS Moscow;

CREATE TABLE Moscow (
    student_id INTEGER PRIMARY KEY,
    score INT
);
DELETE FROM Moscow;
INSERT INTO Moscow (score) VALUES
(90), (87), (88), (91), (89), (92), (86), (93), (85), (94),
(84), (95), (83), (96), (82), (97), (81), (98), (80), (99);

CREATE TABLE SaintPetersburg (
    student_id INTEGER PRIMARY KEY,
    score INT
);
DELETE FROM SaintPetersburg;
INSERT INTO SaintPetersburg (score) VALUES
(89), (88), (90), (87), (91), (86), (92), (85), (93), (84),
(94), (83), (95), (82), (96), (81), (97), (80), (98), (79);

SELECT
    CASE
        WHEN (SELECT COUNT(*) FROM Moscow WHERE score >= 90) > (SELECT COUNT(*) FROM SaintPetersburg WHERE score >= 90)
            THEN 'Moscow University'
        WHEN (SELECT COUNT(*) FROM Moscow WHERE score >= 90) < (SELECT COUNT(*) FROM SaintPetersburg WHERE score >= 90)
            THEN 'Saint Petersburg University'
        ELSE 'No winner'
    END AS winner;