
-- ==========================================
-- STUDYBLOOM
-- Sample Academic Dataset
-- All student records are fictional.
-- ==========================================

USE studybloom;

START TRANSACTION;

-- 01. STUDENT PROFILES

INSERT INTO students
(student_id, name, email, department, admission_year)
VALUES
(1, 'Kiara Sharma', 'kiara@example.com', 'AI & DS', 2023),
(2, 'Anaya Mehta', 'anaya@example.com', 'AI & DS', 2023),
(3, 'Myra Kapoor', 'myra@example.com', 'CSE', 2023),
(4, 'Aarav Verma', 'aarav@example.com', 'CSE', 2023),
(5, 'Ishaan Shah', 'ishaan@example.com', 'IT', 2023),
(6, 'Riya Malhotra', 'riya@example.com', 'AI & DS', 2023),
(7, 'Avni Gupta', 'avni@example.com', 'CSE', 2023),
(8, 'Kabir Joshi', 'kabir@example.com', 'IT', 2023),
(9, 'Tara Singh', 'tara@example.com', 'AI & DS', 2023),
(10, 'Misha Rao', 'misha@example.com', 'CSE', 2023);


-- 02. ACADEMIC COURSES

INSERT INTO courses
(course_id, course_name, credits, department)
VALUES
(1, 'Artificial Intelligence', 4, 'AI & DS'),
(2, 'Java Programming', 4, 'CSE'),
(3, 'Database Management Systems', 4, 'CSE'),
(4, 'Data Structures', 4, 'CSE'),
(5, 'Machine Learning', 3, 'AI & DS'),
(6, 'Web Development', 3, 'IT');


-- 03. COURSE ENROLLMENTS

INSERT INTO enrollments
(enrollment_id, student_id, course_id, semester)
VALUES
(1, 1, 1, 7),
(2, 1, 5, 7),
(3, 2, 1, 7),
(4, 2, 3, 7),
(5, 3, 2, 7),
(6, 3, 4, 7),
(7, 4, 2, 7),
(8, 4, 3, 7),
(9, 5, 6, 7),
(10, 5, 3, 7),
(11, 6, 1, 7),
(12, 6, 5, 7),
(13, 7, 2, 7),
(14, 7, 4, 7),
(15, 8, 6, 7),
(16, 8, 3, 7),
(17, 9, 1, 7),
(18, 9, 5, 7),
(19, 10, 2, 7),
(20, 10, 4, 7);


-- 04. MID-SEMESTER RESULTS

INSERT INTO marks
(enrollment_id, exam_type, score, exam_date)
VALUES
(1, 'Mid Semester', 85, '2026-09-15'),
(2, 'Mid Semester', 88, '2026-09-15'),
(3, 'Mid Semester', 76, '2026-09-15'),
(4, 'Mid Semester', 82, '2026-09-15'),
(5, 'Mid Semester', 91, '2026-09-15'),
(6, 'Mid Semester', 84, '2026-09-15'),
(7, 'Mid Semester', 72, '2026-09-15'),
(8, 'Mid Semester', 75, '2026-09-15'),
(9, 'Mid Semester', 89, '2026-09-15'),
(10, 'Mid Semester', 78, '2026-09-15'),
(11, 'Mid Semester', 94, '2026-09-15'),
(12, 'Mid Semester', 90, '2026-09-15'),
(13, 'Mid Semester', 65, '2026-09-15'),
(14, 'Mid Semester', 69, '2026-09-15'),
(15, 'Mid Semester', 58, '2026-09-15'),
(16, 'Mid Semester', 62, '2026-09-15'),
(17, 'Mid Semester', 87, '2026-09-15'),
(18, 'Mid Semester', 92, '2026-09-15'),
(19, 'Mid Semester', 81, '2026-09-15'),
(20, 'Mid Semester', 79, '2026-09-15');


-- 05. END-SEMESTER RESULTS

INSERT INTO marks
(enrollment_id, exam_type, score, exam_date)
VALUES
(1, 'End Semester', 94, '2026-11-20'),
(2, 'End Semester', 96, '2026-11-20'),
(3, 'End Semester', 88, '2026-11-20'),
(4, 'End Semester', 90, '2026-11-20'),
(5, 'End Semester', 95, '2026-11-20'),
(6, 'End Semester', 92, '2026-11-20'),
(7, 'End Semester', 81, '2026-11-20'),
(8, 'End Semester', 85, '2026-11-20'),
(9, 'End Semester', 93, '2026-11-20'),
(10, 'End Semester', 86, '2026-11-20'),
(11, 'End Semester', 98, '2026-11-20'),
(12, 'End Semester', 97, '2026-11-20'),
(13, 'End Semester', 78, '2026-11-20'),
(14, 'End Semester', 83, '2026-11-20'),
(15, 'End Semester', 52, '2026-11-20'),
(16, 'End Semester', 59, '2026-11-20'),
(17, 'End Semester', 93, '2026-11-20'),
(18, 'End Semester', 95, '2026-11-20'),
(19, 'End Semester', 89, '2026-11-20'),
(20, 'End Semester', 88, '2026-11-20');

COMMIT;
