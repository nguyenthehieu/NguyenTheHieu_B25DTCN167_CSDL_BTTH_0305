SELECT s.id AS student_id, s.full_name, s.date_of_birth
FROM students s
WHERE s.date_of_birth > (
    SELECT date_of_birth
    FROM students
    WHERE id = 'SV001'
);

SELECT s.id AS student_id, s.full_name, e.score
FROM enrollments e
JOIN students s ON e.student_id = s.id
JOIN courses c ON e.course_id = c.id
WHERE c.course_name = 'Tiếng Anh Giao Tiếp'
AND e.score = (
    SELECT MAX(e2.score)
    FROM enrollments e2
    JOIN courses c2 ON e2.course_id = c2.id
    WHERE c2.course_name = 'Tiếng Anh Giao Tiếp'
);

SELECT s.id AS student_id, s.full_name, s.date_of_birth, s.gender
FROM students s
WHERE NOT EXISTS (
    SELECT 1
    FROM enrollments e
    WHERE e.student_id = s.id
);

DELETE FROM enrollments
WHERE course_id = (
    SELECT id
    FROM courses
    WHERE course_name = 'Triết học'
);

DELETE FROM courses
WHERE course_name = 'Triết học';