DROP TABLE IF EXISTS Follow;
CREATE TABLE Follow (
    followee VARCHAR(50),
    follower VARCHAR(50)
);
DELETE FROM Follow;
INSERT INTO Follow (followee, follower) VALUES
('John', 'Alice'), ('Alice', 'Bob'), ('Bob', 'Edward'),
('Bob', 'George'), ('Donald', 'Edward'), ('Edward', 'Frank'),
('Edward', 'George'), ('George', 'Helen'), ('Helen', 'Isabel'),
('Isabel', 'John'), ('Cena', 'John'), ('David', 'Alice'),
('Eva', 'John'), ('Cena', 'Isabel'), ('Eva', 'John'),
('Alice', 'David'), ('Helen', 'Alice'), ('David', 'Helen'),
('Isabel', 'David'), ('Eva', 'George');

SELECT followee AS user, COUNT(*) AS followers
FROM Follow
WHERE followee IN (SELECT DISTINCT follower FROM Follow)
GROUP BY followee
ORDER BY user;