
// =============================================
// STUDYBLOOM
// Where data meets academic growth
// =============================================

const colors = [
    "#e7a5c6",
    "#c6b0e7",
    "#a8d5ba",
    "#f5cba7",
    "#e8c9df",
    "#b8d8eb"
];

let allStudents = [];


// 01. API CONNECTION

async function fetchData(endpoint) {
    const response = await fetch(`/api/${endpoint}`);

    if (!response.ok) {
        throw new Error(
            `Unable to load ${endpoint}: ${response.status}`
        );
    }

    return await response.json();
}


// SAFE TEXT FOR HTML

function escapeHTML(value) {
    const element = document.createElement("div");
    element.textContent = value ?? "";
    return element.innerHTML;
}


// 02. DASHBOARD STATISTICS

async function loadDashboard() {
    const data = await fetchData("dashboard");

    document.getElementById("total-students")
        .textContent = data.total_students;

    document.getElementById("total-courses")
        .textContent = data.total_courses;

    document.getElementById("average-score")
        .textContent = Number(data.average_score)
            .toFixed(2) + "%";

    document.getElementById("top-performers")
        .textContent = data.top_performers;
}


// 03. COURSE CANVAS

async function loadCourseChart() {
    const data = await fetchData("courses");

    new Chart(
        document.getElementById("courseChart"),
        {
            type: "bar",

            data: {
                labels: data.map(
                    course => course.course_name
                ),

                datasets: [{
                    label: "Average Score",
                    data: data.map(
                        course => course.average_score
                    ),
                    backgroundColor: colors,
                    borderRadius: 10,
                    borderSkipped: false
                }]
            },

            options: {
                responsive: true,
                maintainAspectRatio: false,
                indexAxis: "y",

                plugins: {
                    legend: {
                        display: false
                    }
                },

                scales: {
                    x: {
                        beginAtZero: true,
                        max: 100,
                        grid: {
                            color: "#f3eaf0"
                        }
                    },

                    y: {
                        grid: {
                            display: false
                        }
                    }
                }
            }
        }
    );
}


// 04. BLOOM SPECTRUM

async function loadDistributionChart() {
    const data = await fetchData("distribution");

    const statusColors = {
        "Super Bloom": "#e7a5c6",
        "Flourishing": "#c6b0e7",
        "Growing": "#a8d5ba",
        "Budding": "#f5cba7",
        "Needs Support": "#e8c9df"
    };

    new Chart(
        document.getElementById("distributionChart"),
        {
            type: "doughnut",

            data: {
                labels: data.map(
                    item => item.bloom_status
                ),

                datasets: [{
                    data: data.map(
                        item => item.student_count
                    ),

                    backgroundColor: data.map(
                        item => statusColors[
                            item.bloom_status
                        ] || "#dddddd"
                    ),

                    borderColor: "#ffffff",
                    borderWidth: 5,
                    hoverOffset: 10
                }]
            },

            options: {
                responsive: true,
                maintainAspectRatio: false,
                cutout: "65%",

                plugins: {
                    legend: {
                        position: "bottom",

                        labels: {
                            usePointStyle: true,
                            padding: 15
                        }
                    }
                }
            }
        }
    );
}


// 05. BLOOM BOARD - LEADERBOARD

async function loadLeaderboard() {
    const students = await fetchData("leaderboard");

    const tbody = document.getElementById(
        "leaderboard-body"
    );

    const medals = {
        1: "🥇",
        2: "🥈",
        3: "🥉"
    };

    const bloomIcons = {
        "Super Bloom": "🌺",
        "Flourishing": "🌷",
        "Growing": "🌱",
        "Budding": "🌻",
        "Needs Support": "🤍"
    };

    tbody.innerHTML = students.map(student => `
        <tr>
            <td>
                ${medals[student.student_rank]
                    || student.student_rank}
            </td>

            <td>
                <strong>
                    ${escapeHTML(student.name)}
                </strong>
            </td>

            <td>
                ${escapeHTML(student.department)}
            </td>

            <td>
                ${Number(student.average_score)
                    .toFixed(2)}%
            </td>

            <td>
                <span class="status">
                    ${bloomIcons[student.bloom_status] || ""}
                    ${escapeHTML(student.bloom_status)}
                </span>
            </td>
        </tr>
    `).join("");
}


// 06. BLOOM JOURNEY

async function loadGrowthChart() {
    const data = await fetchData("growth");

    new Chart(
        document.getElementById("growthChart"),
        {
            type: "bar",

            data: {
                labels: data.map(
                    student => student.name.split(" ")[0]
                ),

                datasets: [
                    {
                        label: "Mid Semester",

                        data: data.map(
                            student => student.mid_average
                        ),

                        backgroundColor: "#c6b0e7",
                        borderRadius: 7
                    },

                    {
                        label: "End Semester",

                        data: data.map(
                            student => student.end_average
                        ),

                        backgroundColor: "#e7a5c6",
                        borderRadius: 7
                    }
                ]
            },

            options: {
                responsive: true,
                maintainAspectRatio: false,

                scales: {
                    y: {
                        beginAtZero: true,
                        max: 100,

                        grid: {
                            color: "#f3eaf0"
                        }
                    },

                    x: {
                        grid: {
                            display: false
                        }
                    }
                },

                plugins: {
                    legend: {
                        position: "bottom",

                        labels: {
                            usePointStyle: true
                        }
                    }
                }
            }
        }
    );
}


// 07. STUDENT DIRECTORY

function renderStudents(students) {
    const grid = document.getElementById(
        "student-grid"
    );

    if (students.length === 0) {
        grid.innerHTML = "<p>No students found.</p>";
        return;
    }

    grid.innerHTML = students.map((student, index) => {
        const initials = student.name
            .split(" ")
            .map(word => word[0])
            .slice(0, 2)
            .join("");

        return `
            <article class="student-card">

                <div class="avatar"
                    style="background:
                    ${colors[index % colors.length]}">

                    ${escapeHTML(initials)}

                </div>

                <h3>
                    ${escapeHTML(student.name)}
                </h3>

                <p class="muted">
                    ${escapeHTML(student.department)}
                </p>

                <small>
                    Batch ${student.admission_year}
                </small>

                <br>

                <button
                    onclick="openReport(
                        ${Number(student.student_id)}
                    )">

                    View Bloom Report 🌷

                </button>

            </article>
        `;
    }).join("");
}


async function loadStudents() {
    allStudents = await fetchData("students");

    renderStudents(allStudents);
}


// 08. SEARCH STUDENTS

document.getElementById("student-search")
    .addEventListener("input", event => {

        const search = event.target.value
            .trim()
            .toLowerCase();

        const filtered = allStudents.filter(
            student =>
                student.name.toLowerCase()
                    .includes(search)

                ||

                student.department.toLowerCase()
                    .includes(search)
        );

        renderStudents(filtered);
    });


// 09. INDIVIDUAL BLOOM REPORT

async function openReport(studentId) {
    try {
        const records = await fetchData(
            `students/${studentId}`
        );

        document.getElementById("report-name")
            .textContent = records[0].name
                + "'s Bloom Report 🌷";

        const average = records.reduce(
            (sum, record) =>
                sum + Number(record.score), 0
        ) / records.length;

        document.getElementById("report-content")
            .innerHTML = `
                <div class="stat-card lavender">
                    <p>Academic Average</p>
                    <h2>${average.toFixed(2)}%</h2>
                    <small>
                        Every step is a step forward.
                    </small>
                </div>

                <br>

                <div class="table-wrapper">
                    <table>
                        <thead>
                            <tr>
                                <th>Course</th>
                                <th>Exam</th>
                                <th>Score</th>
                            </tr>
                        </thead>

                        <tbody>
                            ${records.map(record => `
                                <tr>
                                    <td>
                                        ${escapeHTML(
                                            record.course_name
                                        )}
                                    </td>

                                    <td>
                                        ${escapeHTML(
                                            record.exam_type
                                        )}
                                    </td>

                                    <td>
                                        ${record.score}%
                                    </td>
                                </tr>
                            `).join("")}
                        </tbody>
                    </table>
                </div>
            `;

        document.getElementById("student-dialog")
            .showModal();

    } catch (error) {
        alert(error.message);
    }
}


document.getElementById("close-dialog")
    .addEventListener("click", () => {

        document.getElementById("student-dialog")
            .close();

    });


// 10. CARE CORNER

async function loadSupport() {
    const students = await fetchData("support");

    const container = document.getElementById(
        "support-list"
    );

    if (students.length === 0) {
        container.innerHTML = `
            <p>Everyone is growing beautifully! 🌸</p>
        `;
        return;
    }

    container.innerHTML = students.map(student => `
        <div class="support-card">

            <h3>
                🌱 ${escapeHTML(student.name)}
            </h3>

            <p>
                Department:
                ${escapeHTML(student.department)}
            </p>

            <p>
                Academic Average:
                ${Number(student.average_score)
                    .toFixed(2)}%
            </p>

            <small class="muted">
                Recommended: additional practice,
                personalized guidance and regular
                progress reviews.
            </small>

        </div>
    `).join("");
}


// 11. INITIALIZE STUDYBLOOM

async function initializeDashboard() {

    const results = await Promise.allSettled([
        loadDashboard(),
        loadCourseChart(),
        loadDistributionChart(),
        loadLeaderboard(),
        loadGrowthChart(),
        loadStudents(),
        loadSupport()
    ]);

    const failures = results.filter(
        result => result.status === "rejected"
    );

    if (failures.length > 0) {
        console.error(failures);

        document.getElementById("error-message")
            .textContent =
                "Some data could not be loaded. "
                + "Please check the API and database connection.";
    }
}

initializeDashboard();
