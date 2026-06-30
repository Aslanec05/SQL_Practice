DELIMITER //
CREATE FUNCTION REPEAT_AFTER_ME(delimiter VARCHAR(255), n INT) RETURNS VARCHAR(1000)
DETERMINISTIC
BEGIN
    DECLARE i INT DEFAULT 0;
    DECLARE res VARCHAR(1000) DEFAULT '';
    WHILE i <= n DO
        SET res = CONCAT(res, i);
        IF i < n THEN
            SET res = CONCAT(res, ' ', delimiter, ' ');
        END IF;
        SET i = i + 1;
    END WHILE;
    RETURN res;
END //
DELIMITER ;