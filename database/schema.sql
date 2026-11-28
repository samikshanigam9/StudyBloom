
-- =============================================
-- STUDYBLOOM - Student Academic Analytics
-- Database Schema
-- Where data meets academic growth
-- =============================================

CREATE DATABASE IF NOT EXISTS studybloom;

USE studybloom;


-- 01. STUDENTS
-- Stores student information

CREATE TABLE IF NOT EXISTS students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    department VARCHAR(100) NOT NULL,
    admission_year YEAR NOT NULL
);


-- 02. COURSES
-- Stores available academic courses

CREATE TABLE IF NOT EXISTS courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    credits INT NOT NULL,
    department VARCHAR(100) NOT NULL,

    CHECK (credits BETWEEN 1 AND 6)
);


-- 03. ENROLLMENTS
-- Connects students with their courses

CREATE TABLE IF NOT EXISTS enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    semester INT NOT NULL,

    FOREIGN KEY (student_id)
        REFERENCES students(student_id)
        ON DELETE CASCADE,

    FOREIGN KEY (course_id)
        REFERENCES courses(course_id)
        ON DELETE CASCADE,

    UNIQUE (student_id, course_id, semester),

    CHECK (semester BETWEEN 1 AND 8)
);


-- 04. MARKS
-- Stores examination scores

CREATE TABLE IF NOT EXISTS marks (
    mark_id INT PRIMARY KEY AUTO_INCREMENT,
    enrollment_id INT NOT NULL,
    exam_type VARCHAR(30) NOT NULL,
    score DECIMAL(5,2) NOT NULL,
    exam_date DATE NOT NULL,

    FOREIGN KEY (enrollment_id)
        REFERENCES enrollments(enrollment_id)
        ON DELETE CASCADE,

    CHECK (score BETWEEN 0 AND 100)
);

