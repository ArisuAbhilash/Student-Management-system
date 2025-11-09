-- functions.sql
USE student_mgmt;
DELIMITER //

-- Function to get latest grade for a student in a course
CREATE FUNCTION get_grade(p_student_id INT, p_course_id INT)
RETURNS VARCHAR(3)
DETERMINISTIC
BEGIN
    DECLARE v_grade VARCHAR(3);
    SELECT g.grade INTO v_grade
    FROM grades g
    JOIN enrollments e ON g.enrollment_id = e.enrollment_id
    WHERE e.student_id = p_student_id AND e.course_id = p_course_id
    ORDER BY g.grade_id DESC
    LIMIT 1;
    RETURN COALESCE(v_grade, 'NA');
END;
//

DELIMITER ;
