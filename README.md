<div align="center">

# 🌷 StudyBloom

### Where Data Meets Academic Growth

*Progress, not perfection. Every little step counts.*

![MySQL](https://img.shields.io/badge/MySQL-Database-E7A5C6?style=for-the-badge&logo=mysql&logoColor=white)
![Python](https://img.shields.io/badge/Python-Backend-B6A0D9?style=for-the-badge&logo=python&logoColor=white)
![FastAPI](https://img.shields.io/badge/FastAPI-REST_API-8DBFA3?style=for-the-badge&logo=fastapi&logoColor=white)
![JavaScript](https://img.shields.io/badge/JavaScript-Frontend-E5B88F?style=for-the-badge&logo=javascript&logoColor=white)

</div>

---

## 🌸 About StudyBloom

StudyBloom is a full-stack academic analytics application
that transforms relational data into meaningful academic
insights through an interactive, pastel-themed dashboard.

It combines advanced SQL queries, relational database
design, REST APIs and data visualization to monitor
academic performance and student growth.

## 🎀 Dashboard

![Dashboard](screenshots/dashboard.png)

## ✨ Features

| Feature | Description |
|---|---|
| 🌷 Overview | Real-time database statistics |
| 🏆 Bloom Board | SQL-powered student rankings |
| 📚 Course Canvas | Subject-wise performance analytics |
| 🌱 Bloom Journey | Academic growth tracking |
| 🎨 Bloom Spectrum | Performance distribution |
| 🎀 Student Directory | Searchable student profiles |
| 💌 Bloom Reports | Individual academic reports |
| 🤍 Care Corner | Academic support identification |

## 📊 Academic Analytics

![Analytics](screenshots/analytics.png)

## 🏆 Bloom Board

![Leaderboard](screenshots/leaderboard.png)

## 💌 Student Bloom Report

![Student Report](screenshots/student-report.png)

## 🪻 Technology Stack

| Layer | Technology |
|---|---|
| Database | MySQL |
| Backend | Python, FastAPI |
| Frontend | HTML5, CSS3, JavaScript |
| Visualization | Chart.js |
| Database Integration | MySQL Connector |
| Version Control | Git, GitHub |

## 🗄️ Database Architecture

```mermaid
erDiagram
    STUDENTS ||--o{ ENROLLMENTS : has
    COURSES ||--o{ ENROLLMENTS : includes
    ENROLLMENTS ||--o{ MARKS : records
```

### Sample Dataset

- 10 fictional students
- 6 academic courses
- 20 course enrollments
- 40 examination records
- 4 interconnected relational tables

## 🌿 SQL Concepts Implemented

- DDL and DML
- CRUD operations
- Primary and foreign keys
- UNIQUE, CHECK and NOT NULL constraints
- INNER JOIN and LEFT JOIN
- Aggregate functions
- GROUP BY and HAVING
- Subqueries
- CASE expressions
- Window functions — RANK()
- Conditional aggregation
- Database views
- Transactions, COMMIT and ROLLBACK

## ⚙️ Getting Started

### Clone the repository

```bash
git clone https://github.com/samikshanigam9/StudyBloom.git
cd StudyBloom
```

### Set up the virtual environment

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

### Configure MySQL

Execute the following files in order:

1. database/schema.sql
2. database/sample_data.sql
3. database/queries.sql

Create a `.env` file using `.env.example`
and configure your local MySQL credentials.

### Run the application

```bash
python -m uvicorn app:app --port 8001
```

Dashboard: http://localhost:8001

API Documentation: http://localhost:8001/docs

## 🔐 Security Practices

- Environment-based database configuration
- Parameterized SQL queries
- Relational integrity constraints
- Credentials excluded from version control
- Fictional academic dataset

This application is intended for local educational
and portfolio demonstration purposes.

## 🌷 Developer

**Samiksha Nigam**

B.Tech — Artificial Intelligence & Data Science

Passionate about software development,
artificial intelligence and data-driven solutions.

---

<div align="center">

### 🌸 Made for growing minds.

**StudyBloom — Where Data Meets Academic Growth.**

</div>