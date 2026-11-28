
-- ============================================
-- STUDYBLOOM - Academic Analytics
-- Where data meets academic growth
-- ============================================

USE studybloom;


-- 01. STUDENT DIRECTORY
-- SELECT, ORDER BY

SELECT *
FROM students
ORDER BY name;


-- 02. STUDENTS BY DEPARTMENT
-- GROUP BY, COUNT

SELECT department,
       COUNT(*) AS total_students
FROM students
GROUP BY department;


-- 03. STUDENT REPORT CARDS
-- Multiple INNER JOINs

SELECT
    s.name,
    c.course_name,
    e.semester,
    m.exam_type,
    m.score,
    m.exam_date
FROM students s
JOIN enrollments e
    ON s.student_id = e.student_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN marks m
    ON e.enrollment_id = m.enrollment_id
ORDER BY s.name, m.exam_date;


-- 04. COURSE CANVAS
-- Aggregate functions and LEFT JOIN

SELECT
    c.course_name,
    COUNT(DISTINCT e.student_id) AS students,
    ROUND(AVG(m.score), 2) AS average_score,
    MAX(m.score) AS highest_score,
    MIN(m.score) AS lowest_score
FROM courses c
LEFT JOIN enrollments e
    ON c.course_id = e.course_id
LEFT JOIN marks m
    ON e.enrollment_id = m.enrollment_id
GROUP BY c.course_id, c.course_name
ORDER BY average_score DESC;


-- 05. BLOOM BOARD
-- Student leaderboard using RANK()

SELECT
    s.name,
    s.department,
    ROUND(AVG(m.score), 2) AS average_score,
    RANK() OVER (
        ORDER BY AVG(m.score) DESC
    ) AS student_rank
FROM students s
JOIN enrollments e
    ON s.student_id = e.student_id
JOIN marks m
    ON e.enrollment_id = m.enrollment_id
GROUP BY s.student_id, s.name, s.department
ORDER BY student_rank;


-- 06. BLOOM CATEGORIES
-- CASE expressions and database views

CREATE OR REPLACE VIEW student_performance AS
SELECT
    s.student_id,
    s.name,
    s.department,
    ROUND(AVG(m.score), 2) AS average_score,
    CASE
        WHEN AVG(m.score) >= 90
            THEN 'Super Bloom'
        WHEN AVG(m.score) >= 80
            THEN 'Flourishing'
        WHEN AVG(m.score) >= 70
            THEN 'Growing'
        WHEN AVG(m.score) >= 60
            THEN 'Budding'
        ELSE 'Needs Support'
    END AS bloom_status
FROM students s
JOIN enrollments e
    ON s.student_id = e.student_id
JOIN marks m
    ON e.enrollment_id = m.enrollment_id
GROUP BY s.student_id, s.name, s.department;

SELECT *
FROM student_performance
ORDER BY average_score DESC;


-- 07. BLOOM JOURNEY
-- Academic growth and conditional aggregation

CREATE OR REPLACE VIEW student_growth AS
SELECT
    s.student_id,
    s.name,
    s.department,
    ROUND(AVG(
        CASE WHEN m.exam_type = 'Mid Semester'
        THEN m.score END
    ), 2) AS mid_average,

    ROUND(AVG(
        CASE WHEN m.exam_type = 'End Semester'
        THEN m.score END
    ), 2) AS end_average,

    ROUND(
        AVG(CASE
            WHEN m.exam_type = 'End Semester'
            THEN m.score END)
        -
        AVG(CASE
            WHEN m.exam_type = 'Mid Semester'
            THEN m.score END),
        2
    ) AS growth

FROM students s
JOIN enrollments e
    ON s.student_id = e.student_id
JOIN marks m
    ON e.enrollment_id = m.enrollment_id
GROUP BY s.student_id, s.name, s.department;

SELECT *
FROM student_growth
ORDER BY growth DESC;


-- 08. CARE CORNER
-- HAVING clause

SELECT
    s.name,
    ROUND(AVG(m.score), 2) AS average_score
FROM students s
JOIN enrollments e
    ON s.student_id = e.student_id
JOIN marks m
    ON e.enrollment_id = m.enrollment_id
GROUP BY s.student_id, s.name
HAVING AVG(m.score) < 70;


-- 09. ABOVE-AVERAGE PERFORMERS
-- Subquery

SELECT name, average_score
FROM student_performance
WHERE average_score > (
    SELECT AVG(average_score)
    FROM student_performance
)
ORDER BY average_score DESC;


-- 10. ACADEMIC DASHBOARD METRICS

SELECT
    (SELECT COUNT(*) FROM students)
        AS total_students,

    (SELECT COUNT(*) FROM courses)
        AS total_courses,

    (SELECT ROUND(AVG(score), 2) FROM marks)
        AS overall_average,

    (SELECT COUNT(*) FROM student_performance
     WHERE average_score >= 90)
        AS super_bloom_students;


-- 11. CRUD OPERATIONS
-- Demonstration without permanent changes

START TRANSACTION;

-- CREATE
INSERT INTO students
(name, email, department, admission_year)
VALUES
('Demo Student', 'demo@example.com', 'CSE', 2024);

-- READ
SELECT *
FROM students
WHERE email = 'demo@example.com';

-- UPDATE
UPDATE students
SET department = 'AI & DS'
WHERE email = 'demo@example.com';

-- DELETE
DELETE FROM students
WHERE email = 'demo@example.com';

ROLLBACK;


-- 12. PERFORMANCE DISTRIBUTION

SELECT bloom_status,
       COUNT(*) AS student_count
FROM student_performance
GROUP BY bloom_status;

