-- triggers.sql
USE student_mgmt;
DELIMITER //

-- Trigger to log grade updates
CREATE TRIGGER trg_before_grade_update
BEFORE UPDATE ON grades
FOR EACH ROW
BEGIN
    INSERT INTO grade_logs (grade_id, old_grade, new_grade, log_date)
    VALUES (OLD.grade_id, OLD.grade, NEW.grade, NOW());
END;
//

DELIMITER ;
