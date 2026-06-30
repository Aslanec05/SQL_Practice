DELIMITER //
CREATE FUNCTION SOLVE(a INT, b INT, c INT) RETURNS DOUBLE
DETERMINISTIC
BEGIN
    DECLARE d DOUBLE;
    SET d = b * b - 4 * a * c;
    IF d < 0 OR a = 0 THEN
        RETURN NULL;
    END IF;
    RETURN (-b - SQRT(d)) / (2 * a);
END //
DELIMITER ;