-- procedures.sql
USE student_mgmt;
DELIMITER //

-- Procedure to add a new student
CREATE PROCEDURE add_student (
    IN p_first_name VARCHAR(50),
    IN p_last_name VARCHAR(50),
    IN p_gender CHAR(1),
    IN p_dob DATE,
    IN p_email VARCHAR(100),
    IN p_phone VARCHAR(15)
)
BEGIN
    INSERT INTO students (first_name, last_name, gender, date_of_birth, email, phone_number)
    VALUES (p_first_name, p_last_name, p_gender, p_dob, p_email, p_phone);
END;
//

-- Procedure to enroll a student in a course
CREATE PROCEDURE enroll_student (
    IN p_student_id INT,
    IN p_course_id INT
)
BEGIN
    INSERT INTO enrollments (student_id, course_id) VALUES (p_student_id, p_course_id);
END;
//

DELIMITER ;
