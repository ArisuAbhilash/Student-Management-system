-- queries.sql
USE student_mgmt;

-- a) List all students with their courses and grades
SELECT s.student_id, s.first_name, s.last_name, c.course_name, g.grade
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
LEFT JOIN grades g ON e.enrollment_id = g.enrollment_id
ORDER BY s.student_id;

-- b) Count number of students enrolled in each course
SELECT c.course_name, COUNT(e.student_id) AS total_students
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name;

-- c) Find students who scored 'A' grade
SELECT s.first_name, s.last_name, c.course_name, g.grade
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN grades g ON e.enrollment_id = g.enrollment_id
JOIN courses c ON e.course_id = c.course_id
WHERE g.grade = 'A';

-- d) Get GPA-like score (simple mapping) - example using CASE
SELECT s.student_id, s.first_name, s.last_name,
AVG(CASE 
    WHEN g.grade = 'A' THEN 4.0
    WHEN g.grade = 'A-' THEN 3.7
    WHEN g.grade = 'B+' THEN 3.3
    WHEN g.grade = 'B' THEN 3.0
    ELSE 0 END) AS avg_score
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN grades g ON e.enrollment_id = g.enrollment_id
GROUP BY s.student_id;
