-- insert_data.sql
USE student_mgmt;

-- Insert students
INSERT INTO students (first_name, last_name, gender, date_of_birth, email, phone_number)
VALUES 
('Abhilash', 'Maurya', 'M', '2003-04-15', 'abhilash@example.com', '9876543210'),
('Riya', 'Sharma', 'F', '2002-11-22', 'riya@example.com', '9876501234'),
('Amit', 'Kumar', 'M', '2001-09-05', 'amit@example.com', '9876000000'),
('Neha', 'Verma', 'F', '2004-01-12', 'neha@example.com', '9812345678');

-- Insert courses
INSERT INTO courses (course_name, credits) VALUES
('Database Systems', 4),
('Python Programming', 3),
('Web Development', 3);

-- Insert enrollments
INSERT INTO enrollments (student_id, course_id) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 1),
(1, 2);

-- Insert grades
INSERT INTO grades (enrollment_id, grade) VALUES
(1, 'A'),
(2, 'B+'),
(3, 'A-'),
(4, 'B'),
(5, 'A');
