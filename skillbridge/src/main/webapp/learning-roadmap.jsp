
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.html");
        return;
    }

    String fullName = (String) session.getAttribute("fullName");
    if (fullName == null) fullName = "Learner";

    String safeName = fullName
        .replace("&", "&amp;")
        .replace("<", "&lt;")
        .replace(">", "&gt;")
        .replace("\"", "&quot;")
        .replace("'", "&#39;");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Learning Roadmap | SkillBridge</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">

<style>
:root {
    --black: #0B0B0D;
    --card: #171719;
    --panel: #202023;
    --gold: #D4AF75;
    --gold-light: #E8CCA0;
    --ivory: #F5F1E8;
    --muted: #A7A29A;
    --border: #34302A;
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Inter', sans-serif;
    background: var(--black);
    color: var(--ivory);
    min-height: 100vh;
    padding: 35px 22px;
}

.container {
    max-width: 1150px;
    margin: auto;
}

.header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 20px;
    margin-bottom: 32px;
}

.header h1 {
    font-size: 30px;
    font-weight: 800;
    letter-spacing: -1px;
    margin-bottom: 9px;
}

.header p {
    color: var(--muted);
    font-size: 14px;
}

.dashboard-btn {
    background: var(--gold);
    color: #0B0B0D;
    padding: 13px 20px;
    text-decoration: none;
    border-radius: 8px;
    font-size: 13px;
    font-weight: 700;
    transition: 0.3s;
    white-space: nowrap;
}

.dashboard-btn:hover {
    background: var(--gold-light);
    transform: translateY(-2px);
}

.hero {
    position: relative;
    overflow: hidden;
    padding: 42px;
    border-radius: 17px;
    background: linear-gradient(120deg, #202023, #171719);
    border: 1px solid var(--border);
    margin-bottom: 38px;
}

.hero::after {
    content: "";
    position: absolute;
    width: 220px;
    height: 220px;
    border: 1px solid rgba(212,175,117,0.18);
    border-radius: 50%;
    right: -65px;
    top: -85px;
}

.hero-label {
    color: var(--gold);
    font-size: 11px;
    font-weight: 700;
    letter-spacing: 2px;
    text-transform: uppercase;
    margin-bottom: 15px;
}

.hero h2 {
    font-size: 29px;
    margin-bottom: 13px;
    letter-spacing: -0.7px;
}

.hero p {
    color: var(--muted);
    max-width: 650px;
    line-height: 1.8;
    font-size: 14px;
}

.section-heading {
    margin-bottom: 20px;
}

.section-heading h2 {
    font-size: 21px;
    margin-bottom: 8px;
}

.section-heading p {
    color: var(--muted);
    font-size: 13px;
}

.career-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
    gap: 18px;
    margin-bottom: 30px;
}

.career-card {
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 13px;
    padding: 24px;
    cursor: pointer;
    transition: 0.3s;
}

.career-card:hover,
.career-card.active {
    border-color: var(--gold);
    transform: translateY(-4px);
    background: #202023;
}

.career-number {
    color: var(--gold);
    font-size: 12px;
    font-weight: 700;
    letter-spacing: 1px;
    margin-bottom: 18px;
}

.career-card h3 {
    color: var(--gold-light);
    font-size: 17px;
    margin-bottom: 11px;
}

.career-card p {
    color: var(--muted);
    font-size: 13px;
    line-height: 1.7;
}

.select-text {
    color: var(--gold);
    font-size: 11px;
    font-weight: 700;
    margin-top: 20px;
    letter-spacing: 0.5px;
}

.roadmap {
    background: var(--card);
    border: 1px solid var(--border);
    padding: 30px;
    border-radius: 15px;
    min-height: 250px;
}

.roadmap-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 15px;
    margin-bottom: 25px;
    flex-wrap: wrap;
}

.roadmap-header h2 {
    color: var(--gold-light);
    font-size: 21px;
}

.roadmap-tag {
    color: var(--gold);
    background: rgba(212,175,117,0.10);
    border: 1px solid rgba(212,175,117,0.25);
    border-radius: 20px;
    padding: 7px 13px;
    font-size: 11px;
    font-weight: 700;
}

.level {
    margin-bottom: 17px;
    padding: 23px;
    background: #101012;
    border: 1px solid var(--border);
    border-left: 3px solid var(--gold);
    border-radius: 11px;
}

.level h3 {
    color: var(--gold);
    font-size: 15px;
    margin-bottom: 15px;
}

.level ul {
    padding-left: 20px;
    color: #D5D0C7;
    line-height: 2.2;
    font-size: 13px;
}

.level li::marker {
    color: var(--gold);
}

.note {
    color: var(--muted);
    font-size: 12px;
    margin-top: 22px;
    line-height: 1.7;
}

.empty-message {
    color: var(--muted);
    line-height: 1.8;
    font-size: 14px;
}

.footer {
    text-align: center;
    margin-top: 35px;
    padding-top: 20px;
    border-top: 1px solid var(--border);
    color: var(--muted);
    font-size: 11px;
    letter-spacing: 1px;
}

@media(max-width: 600px) {
    body {
        padding: 20px 14px;
    }

    .header {
        align-items: flex-start;
        flex-direction: column;
    }

    .header h1 {
        font-size: 25px;
    }

    .hero {
        padding: 26px;
    }

    .hero h2 {
        font-size: 23px;
    }

    .roadmap {
        padding: 20px;
    }
}
</style>
</head>

<body>

<div class="container">

    <div class="header">
        <div>
            <h1>Learning Roadmap</h1>
            <p>Welcome, <%= safeName %>! Build your skills step by step.</p>
        </div>

        <a href="dashboard.jsp" class="dashboard-btn">
            ← Dashboard
        </a>
    </div>

    <div class="hero">
        <div class="hero-label">Your Learning Journey</div>
        <h2>Learn Today. Lead Tomorrow.</h2>
        <p>
            Choose your career goal and explore a structured learning
            path from beginner to advanced level. Build the right
            foundation for your professional journey.
        </p>
    </div>

    <div class="section-heading">
        <h2>Choose Your Career Path</h2>
        <p>Select a career to explore its structured learning roadmap.</p>
    </div>

    <div class="career-grid">

        <div class="career-card" onclick="showRoadmap('software', this)">
            <div class="career-number">01 / CAREER PATH</div>
            <h3>Software Developer</h3>
            <p>Learn programming, Java, databases and application development.</p>
            <div class="select-text">EXPLORE ROADMAP →</div>
        </div>

        <div class="career-card" onclick="showRoadmap('data', this)">
            <div class="career-number">02 / CAREER PATH</div>
            <h3>Data Analyst</h3>
            <p>Develop analytical skills using SQL, Python and visualization.</p>
            <div class="select-text">EXPLORE ROADMAP →</div>
        </div>

        <div class="career-card" onclick="showRoadmap('web', this)">
            <div class="career-number">03 / CAREER PATH</div>
            <h3>Web Developer</h3>
            <p>Learn how to build modern and responsive websites.</p>
            <div class="select-text">EXPLORE ROADMAP →</div>
        </div>

        <div class="career-card" onclick="showRoadmap('cloud', this)">
            <div class="career-number">04 / CAREER PATH</div>
            <h3>Cloud Engineer</h3>
            <p>Explore cloud computing, networking and Linux fundamentals.</p>
            <div class="select-text">EXPLORE ROADMAP →</div>
        </div>

    </div>

    <div class="roadmap" id="roadmap">

        <div class="roadmap-header">
            <h2 id="careerTitle">Select a Career Path</h2>
            <span class="roadmap-tag">3 LEARNING LEVELS</span>
        </div>

        <p class="empty-message">
            Select one of the career paths above to view its beginner,
            intermediate and advanced learning roadmap.
        </p>

    </div>

    <div class="footer">
        SKILLBRIDGE | YOUR CAREER GROWTH PARTNER
    </div>

</div>

<script>

const roadmaps = {

    software: {
        title: "Software Developer Roadmap",
        beginner: [
            "Programming Fundamentals",
            "Java Basics",
            "Object-Oriented Programming",
            "HTML and CSS"
        ],
        intermediate: [
            "Advanced Java",
            "Data Structures and Algorithms",
            "MySQL and SQL",
            "JDBC and Database Connectivity"
        ],
        advanced: [
            "Servlets and JSP",
            "Spring Boot Fundamentals",
            "REST API Development",
            "Build a Real-World Project"
        ]
    },

    data: {
        title: "Data Analyst Roadmap",
        beginner: [
            "Excel Fundamentals",
            "Basic Statistics",
            "SQL Fundamentals",
            "Data Concepts"
        ],
        intermediate: [
            "Advanced SQL",
            "Python Fundamentals",
            "Pandas and NumPy",
            "Power BI"
        ],
        advanced: [
            "Data Cleaning",
            "Data Visualization",
            "Dashboard Development",
            "Real-World Data Analysis Project"
        ]
    },

    web: {
        title: "Web Developer Roadmap",
        beginner: [
            "HTML Fundamentals",
            "CSS Fundamentals",
            "JavaScript Basics",
            "Responsive Web Design"
        ],
        intermediate: [
            "Advanced JavaScript",
            "DOM Manipulation",
            "Java Fundamentals",
            "MySQL"
        ],
        advanced: [
            "JDBC",
            "Servlets and JSP",
            "REST APIs",
            "Full-Stack Web Project"
        ]
    },

    cloud: {
        title: "Cloud Engineer Roadmap",
        beginner: [
            "Computer Networking Basics",
            "Linux Fundamentals",
            "Operating System Concepts",
            "Cloud Computing Basics"
        ],
        intermediate: [
            "Cloud Service Models",
            "Virtual Machines",
            "Cloud Storage",
            "Security Fundamentals"
        ],
        advanced: [
            "Cloud Architecture Basics",
            "Deployment Concepts",
            "Monitoring and Management",
            "Cloud-Based Project"
        ]
    }
};

function showRoadmap(type, selectedCard) {

    document.querySelectorAll(".career-card").forEach(card => {
        card.classList.remove("active");
    });

    selectedCard.classList.add("active");

    const data = roadmaps[type];

    document.getElementById("roadmap").innerHTML = `
        <div class="roadmap-header">
            <h2>${data.title}</h2>
            <span class="roadmap-tag">LEARNING PATH</span>
        </div>

        <div class="level">
            <h3>01. Beginner Level</h3>
            <ul>
                ${data.beginner.map(skill => `<li>${skill}</li>`).join("")}
            </ul>
        </div>

        <div class="level">
            <h3>02. Intermediate Level</h3>
            <ul>
                ${data.intermediate.map(skill => `<li>${skill}</li>`).join("")}
            </ul>
        </div>

        <div class="level">
            <h3>03. Advanced Level</h3>
            <ul>
                ${data.advanced.map(skill => `<li>${skill}</li>`).join("")}
            </ul>
        </div>

        <p class="note">
            Follow the learning order and strengthen your knowledge
            at every level.
        </p>
    `;
}

</script>

</body>
</html>
