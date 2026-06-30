DROP TABLE IF EXISTS Files;
CREATE TABLE Files (
    id INTEGER PRIMARY KEY,
    name VARCHAR(40),
    parent_directory_id INT
);
DELETE FROM Files;
INSERT INTO Files (name, parent_directory_id) VALUES
('desktop', NULL), ('test', 1), ('Картинки', 2),
('1.jpg', 3), ('avatar.png', 3), ('certificate.png', 3),
('py.png', 3), ('World_Time_Zones_Map.png', 3), ('Снимок экрана.png', 3),
('Неравенства.djvu', 2), ('Программы', 2), ('image_util.py', 11),
('sort.py', 11), ('Разные файлы', 2), ('astros.json', 14);

WITH RECURSIVE paths AS (
    SELECT id, name, name AS path, parent_directory_id
    FROM Files
    WHERE parent_directory_id IS NULL
    UNION ALL
    SELECT f.id, f.name, p.path || '/' || f.name, f.parent_directory_id
    FROM Files f
    JOIN paths p ON f.parent_directory_id = p.id
)
SELECT id, path FROM paths ORDER BY id;