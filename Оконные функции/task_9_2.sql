DROP TABLE IF EXISTS Numbers;
CREATE TABLE Numbers (num INT);
DELETE FROM Numbers;
INSERT INTO Numbers (num) VALUES (1), (2), (3), (5), (10), (11), (15), (16), (17), (18), (20);

SELECT MIN(num) AS start, MAX(num) AS end
FROM (
    SELECT num, num - ROW_NUMBER() OVER (ORDER BY num) AS grp
    FROM Numbers
) t
GROUP BY grp;