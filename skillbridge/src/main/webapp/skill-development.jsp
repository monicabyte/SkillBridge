
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, java.util.Map" %>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.html");
        return;
    }

    List<Map<String, String>> skills =
        (List<Map<String, String>>) request.getAttribute("skills");

    int completed = 0;
    int inProgress = 0;
    int total = skills == null ? 0 : skills.size();

    if (skills != null) {
        for (Map<String, String> skill : skills) {
            String level = skill.get("progressLevel");

            if ("2".equals(level)) {
                completed++;
            } else if ("1".equals(level)) {
                inProgress++;
            }
        }
    }

    int percentage = total == 0 ? 0 : completed * 100 / total;
%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Skill Development | SkillBridge</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">

<style>

:root {
    --bg-main: #0B0B0D;
    --bg-card: #171719;
    --bg-panel: #202023;
    --gold: #D4AF75;
    --gold-light: #E8CCA0;
    --gold-dark: #A98550;
    --text-main: #F5F1E8;
    --text-muted: #A7A29A;
    --border: #34302A;
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Inter', sans-serif;
}

body {
    background:
        radial-gradient(circle at top right, #292116 0%, transparent 30%),
        var(--bg-main);
    color: var(--text-main);
    padding: 35px 25px;
    min-height: 100vh;
}

.container {
    max-width: 1150px;
    margin: auto;
}

/* HEADER */

.header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
    margin-bottom: 35px;
}

.header h1 {
    font-size: 30px;
    color: var(--text-main);
    font-weight: 800;
}

.header p {
    color: var(--text-muted);
    margin-top: 9px;
    font-size: 13px;
}

.back-btn {
    text-decoration: none;
    color: var(--bg-main);
    background: linear-gradient(135deg, var(--gold-light), var(--gold-dark));
    padding: 12px 20px;
    border-radius: 9px;
    font-size: 13px;
    font-weight: 700;
    transition: 0.3s;
}

.back-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 6px 18px rgba(212,175,117,0.2);
}

/* INTRO */

.intro {
    background: linear-gradient(120deg, #211D16, #302719);
    padding: 30px;
    border-radius: 15px;
    margin-bottom: 25px;
    border: 1px solid #695538;
}

.intro h2 {
    font-size: 23px;
    margin-bottom: 12px;
    color: var(--gold-light);
}

.intro p {
    color: #C5BFB4;
    line-height: 1.8;
    font-size: 13px;
}

/* SUMMARY CARDS */

.stats-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
    gap: 17px;
    margin-bottom: 25px;
}

.stat-card {
    background: var(--bg-card);
    border: 1px solid var(--border);
    border-radius: 13px;
    padding: 23px;
    transition: 0.3s;
}

.stat-card:hover {
    transform: translateY(-4px);
    border-color: var(--gold-dark);
}

.stat-card p {
    color: var(--text-muted);
    font-size: 12px;
    margin-bottom: 13px;
}

.stat-card h2 {
    color: var(--gold);
    font-size: 30px;
}

.stat-card.completed h2 {
    color: #83B99A;
}

.stat-card.progress h2 {
    color: #E8CCA0;
}

/* PROGRESS PANEL */

.progress-panel {
    background: var(--bg-card);
    border: 1px solid var(--border);
    border-radius: 13px;
    padding: 25px;
    margin-bottom: 32px;
}

.progress-heading {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 10px;
    margin-bottom: 17px;
}

.progress-heading h2 {
    font-size: 18px;
}

.progress-heading span {
    color: var(--gold);
    font-weight: 800;
    font-size: 21px;
}

.progress-track {
    height: 11px;
    background: #34302A;
    border-radius: 20px;
    overflow: hidden;
}

.progress-fill {
    height: 100%;
    width: 0%;
    background: linear-gradient(90deg, var(--gold-dark), var(--gold-light));
    border-radius: 20px;
    transition: width 0.4s ease;
}

.progress-info {
    color: var(--text-muted);
    font-size: 12px;
    margin-top: 13px;
}

/* SKILL SECTION */

.section-title {
    font-size: 21px;
    margin-bottom: 22px;
}

.skill-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(230px, 1fr));
    gap: 20px;
}

.skill-card {
    background: var(--bg-card);
    border: 1px solid var(--border);
    border-radius: 14px;
    padding: 23px;
    transition: 0.3s;
}

.skill-card:hover {
    transform: translateY(-4px);
    border-color: var(--gold-dark);
    box-shadow: 0 12px 30px rgba(0,0,0,0.2);
}

.skill-icon {
    font-size: 27px;
    margin-bottom: 16px;
}

.skill-card h3 {
    font-size: 17px;
    margin-bottom: 11px;
    color: var(--text-main);
}

.category {
    display: inline-block;
    background: #302719;
    color: var(--gold-light);
    padding: 7px 12px;
    border-radius: 20px;
    font-size: 11px;
    margin-bottom: 16px;
    border: 1px solid #695538;
}

.skill-card p {
    color: var(--text-muted);
    font-size: 12px;
    line-height: 1.7;
    margin-bottom: 19px;
}

.progress-label {
    display: block;
    font-size: 12px;
    color: #E8CCA0;
    margin-bottom: 9px;
    font-weight: 600;
}

.progress-select {
    width: 100%;
    padding: 12px;
    background: var(--bg-main);
    color: var(--text-main);
    border: 1px solid var(--border);
    border-radius: 8px;
    margin-bottom: 13px;
    cursor: pointer;
    outline: none;
}

.progress-select:focus {
    border-color: var(--gold);
}

.progress-select option {
    background: var(--bg-card);
    color: var(--text-main);
}

.save-btn {
    width: 100%;
    padding: 12px;
    border: none;
    border-radius: 8px;
    background: linear-gradient(135deg, var(--gold-light), var(--gold-dark));
    color: var(--bg-main);
    font-weight: 700;
    font-size: 13px;
    cursor: pointer;
    transition: 0.3s;
}

.save-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 6px 17px rgba(212,175,117,0.2);
}

/* EMPTY STATE */

.empty {
    padding: 35px;
    background: var(--bg-card);
    border: 1px solid var(--border);
    border-radius: 12px;
    color: var(--text-muted);
    grid-column: 1 / -1;
}

/* FOOTER */

.footer {
    margin-top: 38px;
    color: #77716A;
    font-size: 12px;
    text-align: center;
    letter-spacing: 0.5px;
}

/* MOBILE RESPONSIVE */

@media (max-width: 600px) {

    body {
        padding: 22px 13px;
    }

    .header h1 {
        font-size: 25px;
    }

    .intro {
        padding: 22px;
    }

    .progress-panel {
        padding: 19px;
    }

    .section-title {
        font-size: 19px;
    }
}

</style>
</head>

<body>

<div class="container">

    <!-- HEADER -->

    <div class="header">

        <div>
            <h1>Skill Development</h1>
            <p>Explore technical skills and grow your knowledge.</p>
        </div>

        <a href="dashboard.jsp" class="back-btn">
            ← Dashboard
        </a>

    </div>

    <!-- INTRO -->

    <div class="intro">

        <h2>Build Skills. Build Your Future.</h2>

        <p>
            Explore essential technical skills, track your learning
            progress and strengthen your career foundation.
        </p>

    </div>

    <!-- SUMMARY CARDS -->

    <div class="stats-grid">

        <div class="stat-card">
            <p>Total Skills</p>
            <h2 id="totalSkills"><%= total %></h2>
        </div>

        <div class="stat-card completed">
            <p>Completed Skills</p>
            <h2 id="completedSkills"><%= completed %></h2>
        </div>

        <div class="stat-card progress">
            <p>Skills In Progress</p>
            <h2 id="inProgressSkills"><%= inProgress %></h2>
        </div>

    </div>

    <!-- OVERALL PROGRESS -->

    <div class="progress-panel">

        <div class="progress-heading">

            <h2>My Learning Progress</h2>

            <span id="percentage"><%= percentage %>%</span>

        </div>

        <div class="progress-track">

            <div class="progress-fill"
                 id="progressBar"
                 data-progress="<%= percentage %>">
            </div>

        </div>

        <p class="progress-info" id="progressInfo">
            <%= completed %> of <%= total %> skills completed
        </p>

    </div>

    <!-- SKILL CARDS -->

    <h2 class="section-title">
        Available Technical Skills
    </h2>

    <div class="skill-grid">

    <%
        if (skills != null && !skills.isEmpty()) {

            for (Map<String, String> skill : skills) {

                String name = skill.get("skillName");
                String category = skill.get("category");
                String skillId = skill.get("skillId");
                String level = skill.get("progressLevel");

                if (level == null) {
                    level = "0";
                }

                String icon = "💡";

                if ("Programming".equals(category)) icon = "💻";
                else if ("Web Development".equals(category)) icon = "🌐";
                else if ("Database".equals(category)) icon = "🗄️";
                else if ("Data Analytics".equals(category)) icon = "📊";
                else if ("Cybersecurity".equals(category)) icon = "🔐";
                else if ("Cloud Computing".equals(category)) icon = "☁️";
                else if ("Operating Systems".equals(category)) icon = "⚙️";
                else if ("Development Tools".equals(category)) icon = "🛠️";
    %>

        <div class="skill-card">

            <div class="skill-icon"><%= icon %></div>

            <h3><%= name %></h3>

            <span class="category"><%= category %></span>

            <p>
                Explore this skill and strengthen your technical foundation.
            </p>

            <form action="skill-progress" method="post">

                <input type="hidden"
                       name="skillId"
                       value="<%= skillId %>">

                <label class="progress-label">
                    Learning Status
                </label>

                <select name="proficiencyLevel"
                        class="progress-select"
                        required>

                    <option value="0"
                        <%= "0".equals(level) ? "selected" : "" %>>
                        Not Started
                    </option>

                    <option value="1"
                        <%= "1".equals(level) ? "selected" : "" %>>
                        In Progress
                    </option>

                    <option value="2"
                        <%= "2".equals(level) ? "selected" : "" %>>
                        Completed
                    </option>

                </select>

                <button type="submit" class="save-btn">
                    Save Progress
                </button>

            </form>

        </div>

    <%
            }

        } else {
    %>

        <div class="empty">
            No skills are currently available.
        </div>

    <%
        }
    %>

    </div>

    <!-- FOOTER -->

    <div class="footer">
        SkillBridge | Learn Today. Grow Tomorrow.
    </div>

</div>

<!-- LIVE PROGRESS SCRIPT -->

<script>

document.addEventListener("DOMContentLoaded", function () {

    const selects = document.querySelectorAll(".progress-select");

    const totalElement = document.getElementById("totalSkills");
    const completedElement = document.getElementById("completedSkills");
    const inProgressElement = document.getElementById("inProgressSkills");

    const percentageElement = document.getElementById("percentage");
    const progressBar = document.getElementById("progressBar");
    const progressInfo = document.getElementById("progressInfo");

    function updateProgress() {

        let total = selects.length;
        let completed = 0;
        let inProgress = 0;

        selects.forEach(function (select) {

            if (select.value === "2") {
                completed++;
            }

            if (select.value === "1") {
                inProgress++;
            }

        });

        let percentage = total === 0
            ? 0
            : Math.round((completed / total) * 100);

        totalElement.textContent = total;
        completedElement.textContent = completed;
        inProgressElement.textContent = inProgress;

        percentageElement.textContent = percentage + "%";

        progressBar.style.width = percentage + "%";

        progressInfo.textContent =
            completed + " of " + total + " skills completed";

    }

    selects.forEach(function (select) {
        select.addEventListener("change", updateProgress);
    });

    updateProgress();

});

</script>

</body>
</html>
