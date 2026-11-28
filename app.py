
from fastapi import FastAPI, HTTPException
from fastapi.staticfiles import StaticFiles
from fastapi.responses import FileResponse
import mysql.connector
from dotenv import load_dotenv
from pathlib import Path
import os

BASE_DIR = Path(__file__).resolve().parent

load_dotenv(BASE_DIR / ".env", override=True)

app = FastAPI(
    title="StudyBloom",
    description="Student Academic Analytics API",
    version="1.0.0"
)

app.mount(
    "/static",
    StaticFiles(directory=BASE_DIR / "static"),
    name="static"
)


# DATABASE CONNECTION

def get_db_connection():
    return mysql.connector.connect(
        host=os.getenv("DB_HOST"),
        port=int(os.getenv("DB_PORT", "3306")),
        user=os.getenv("DB_USER"),
        password=os.getenv("DB_PASSWORD"),
        database=os.getenv("DB_NAME")
    )


# REUSABLE SQL QUERY FUNCTION

def execute_query(query, params=()):
    connection = None
    cursor = None

    try:
        connection = get_db_connection()
        cursor = connection.cursor(dictionary=True)
        cursor.execute(query, params)
        return cursor.fetchall()

    except mysql.connector.Error as error:
        print(error)
        raise HTTPException(
            status_code=500,
            detail="Database operation failed"
        )

    finally:
        if cursor is not None:
            cursor.close()
        if connection is not None:
            connection.close()


# HOME PAGE

@app.get("/")
def home():
    return FileResponse(
        BASE_DIR / "templates" / "index.html"
    )


# 01. STUDENT DIRECTORY

@app.get("/api/students")
def get_students():
    return execute_query("""
        SELECT *
        FROM students
        ORDER BY name
    """)


# 02. DASHBOARD STATISTICS

@app.get("/api/dashboard")
def get_dashboard():
    return execute_query("""
        SELECT
            (SELECT COUNT(*) FROM students)
                AS total_students,
            (SELECT COUNT(*) FROM courses)
                AS total_courses,
            (SELECT ROUND(AVG(score), 2)
             FROM marks)
                AS average_score,
            (SELECT COUNT(*)
             FROM student_performance
             WHERE bloom_status = 'Super Bloom')
                AS top_performers
    """)[0]


# 03. BLOOM BOARD - LEADERBOARD

@app.get("/api/leaderboard")
def get_leaderboard():
    return execute_query("""
        SELECT *,
            RANK() OVER (
                ORDER BY average_score DESC
            ) AS student_rank
        FROM student_performance
        ORDER BY student_rank
    """)


# 04. COURSE CANVAS

@app.get("/api/courses")
def get_courses():
    return execute_query("""
        SELECT
            c.course_name,
            COUNT(DISTINCT e.student_id)
                AS total_students,
            ROUND(AVG(m.score), 2)
                AS average_score,
            MAX(m.score) AS highest_score,
            MIN(m.score) AS lowest_score
        FROM courses c
        LEFT JOIN enrollments e
            ON c.course_id = e.course_id
        LEFT JOIN marks m
            ON e.enrollment_id = m.enrollment_id
        GROUP BY c.course_id, c.course_name
        ORDER BY average_score DESC
    """)


# 05. BLOOM JOURNEY

@app.get("/api/growth")
def get_growth():
    return execute_query("""
        SELECT *
        FROM student_growth
        ORDER BY growth DESC
    """)


# 06. CARE CORNER

@app.get("/api/support")
def get_support():
    return execute_query("""
        SELECT *
        FROM student_performance
        WHERE average_score < 70
        ORDER BY average_score
    """)


# 07. PERFORMANCE DISTRIBUTION

@app.get("/api/distribution")
def get_distribution():
    return execute_query("""
        SELECT
            bloom_status,
            COUNT(*) AS student_count
        FROM student_performance
        GROUP BY bloom_status
    """)


# 08. INDIVIDUAL STUDENT REPORT

@app.get("/api/students/{student_id}")
def get_student_report(student_id: int):

    records = execute_query("""
        SELECT
            s.name,
            c.course_name,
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
        WHERE s.student_id = %s
        ORDER BY m.exam_date
    """, (student_id,))

    if not records:
        raise HTTPException(
            status_code=404,
            detail="No student report found"
        )

    return records
