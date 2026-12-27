
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.html");
        return;
    }

    String career = (String) request.getAttribute("career");
    String description = (String) request.getAttribute("description");
    String skills = (String) request.getAttribute("skills");
    String education = (String) request.getAttribute("education");
    String workStyle = (String) request.getAttribute("workStyle");

    if (career == null) {
        response.sendRedirect("career-guidance.jsp");
        return;
    }

    if (description == null) description = "";
    if (skills == null) skills = "";
    if (education == null) education = "";
    if (workStyle == null) workStyle = "";

    String[] preparation = {
        "Build a strong foundation in the recommended skills.",
        "Complete beginner-friendly practical projects.",
        "Create a portfolio to demonstrate your learning.",
        "Prepare for technical interviews and assessments."
    };
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Career Insights | SkillBridge</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Inter', sans-serif;
}

body {
    background:
        radial-gradient(circle at top right, #292116 0%, transparent 30%),
        #0B0B0D;
    color: #F5F1E8;
    min-height: 100vh;
}

header {
    background: #111113;
    padding: 21px 7%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    border-bottom: 1px solid #34302A;
}

.logo {
    color: #D4AF75;
    font-size: 25px;
    font-weight: 800;
    letter-spacing: 1px;
}

header a {
    color: #D4AF75;
    text-decoration: none;
    font-size: 13px;
    font-weight: 600;
    transition: 0.3s;
}

header a:hover {
    color: #E8CCA0;
}

main {
    max-width: 1000px;
    margin: 48px auto;
    padding: 0 22px;
}

.heading {
    margin-bottom: 30px;
}

.heading p {
    color: #A7A29A;
    font-size: 14px;
    margin-top: 12px;
    line-height: 1.8;
    max-width: 650px;
}

.tag {
    color: #D4AF75;
    font-size: 11px;
    font-weight: 700;
    letter-spacing: 3px;
}

h1 {
    font-size: 32px;
    margin-top: 14px;
    font-weight: 800;
}

.card {
    background: #171719;
    border: 1px solid #51432F;
    border-radius: 16px;
    padding: 30px;
    margin-bottom: 22px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.18);
}

.career-name {
    color: #D4AF75;
    font-size: 29px;
    margin: 17px 0;
    font-weight: 700;
}

.description {
    color: #B8B1A6;
    line-height: 1.8;
    font-size: 14px;
}

.section-title {
    font-size: 19px;
    margin-bottom: 22px;
    color: #F5F1E8;
}

.skill-list {
    display: flex;
    flex-wrap: wrap;
    gap: 12px;
}

.skill {
    background: #28231B;
    color: #E8CCA0;
    padding: 11px 16px;
    border-radius: 8px;
    font-size: 12px;
    font-weight: 600;
    border: 1px solid #695538;
}

.roadmap-item {
    display: flex;
    gap: 16px;
    margin: 21px 0;
    align-items: flex-start;
}

.number {
    background: #302719;
    color: #E8CCA0;
    border: 1px solid #80663D;
    width: 32px;
    height: 32px;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 13px;
    font-weight: 700;
    flex-shrink: 0;
}

.roadmap-item p {
    color: #C5BFB4;
    line-height: 1.8;
    font-size: 13px;
    padding-top: 5px;
}

.info-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 15px;
}

.info-box {
    background: #0F0F11;
    border: 1px solid #34302A;
    padding: 20px;
    border-radius: 11px;
}

.info-box span {
    color: #A7A29A;
    font-size: 11px;
    letter-spacing: 0.5px;
}

.info-box h3 {
    font-size: 15px;
    margin-top: 11px;
    color: #E8CCA0;
    font-weight: 600;
}

.ai-status {
    border: 1px solid #695538;
    background: #211C15;
    padding: 19px;
    border-radius: 10px;
    color: #E8CCA0;
    font-size: 13px;
    line-height: 1.8;
}

.buttons {
    display: flex;
    gap: 14px;
    flex-wrap: wrap;
    margin-top: 28px;
}

.btn {
    display: inline-block;
    padding: 14px 22px;
    border-radius: 9px;
    text-decoration: none;
    font-size: 13px;
    font-weight: 700;
    transition: 0.3s;
}

.primary {
    background: linear-gradient(135deg, #E8CCA0, #A98550);
    color: #0B0B0D;
}

.primary:hover {
    transform: translateY(-2px);
    box-shadow: 0 7px 20px rgba(212,175,117,0.2);
}

.secondary {
    border: 1px solid #695538;
    color: #E8CCA0;
}

.secondary:hover {
    background: #28231B;
}

footer {
    text-align: center;
    color: #77716A;
    padding: 30px;
    font-size: 11px;
    letter-spacing: 0.5px;
}

@media(max-width: 600px) {
    main {
        margin-top: 32px;
    }

    .card {
        padding: 23px 19px;
    }

    h1 {
        font-size: 26px;
    }

    .career-name {
        font-size: 23px;
    }

    .info-grid {
        grid-template-columns: 1fr;
    }

    header {
        padding: 20px;
    }
}
</style>
</head>

<body>

<header>
    <div class="logo">SkillBridge.</div>
    <a href="dashboard.jsp">← Dashboard</a>
</header>

<main>

    <div class="heading">
        <div class="tag">CAREER INTELLIGENCE</div>
        <h1>Your Career Insights</h1>
        <p>
            Explore your recommended career, develop relevant skills
            and plan your next learning steps.
        </p>
    </div>

    <section class="card">

        <div class="tag">YOUR RECOMMENDED CAREER</div>

        <h2 class="career-name"><%= career %></h2>

        <p class="description"><%= description %></p>

    </section>

    <section class="card">

        <h2 class="section-title">Recommended Skills</h2>

        <div class="skill-list">
            <%
                for (String skill : skills.split(",")) {
            %>
                <span class="skill"><%= skill.trim() %></span>
            <%
                }
            %>
        </div>

    </section>

    <section class="card">

        <h2 class="section-title">Your Career Preparation Roadmap</h2>

        <%
            for (int i = 0; i < preparation.length; i++) {
        %>
            <div class="roadmap-item">
                <div class="number"><%= i + 1 %></div>
                <p><%= preparation[i] %></p>
            </div>
        <%
            }
        %>

    </section>

    <section class="card">

        <h2 class="section-title">Assessment Summary</h2>

        <div class="info-grid">

            <div class="info-box">
                <span>Selected Education</span>
                <h3><%= education %></h3>
            </div>

            <div class="info-box">
                <span>Preferred Work Style</span>
                <h3><%= workStyle %></h3>
            </div>

        </div>

    </section>

    <section class="card">

        <h2 class="section-title">AI Career Assistant</h2>

        <div class="ai-status">
            AI integration is currently under development.
            Your current career recommendations are generated
            using predefined career guidance rules.
        </div>

    </section>

    <div class="buttons">

        <a href="career-guidance.jsp" class="btn primary">
            Retake Assessment
        </a>

        <a href="dashboard.jsp" class="btn secondary">
            Back to Dashboard
        </a>

    </div>

</main>

<footer>
    © 2026 SkillBridge | Empowering Your Career Journey
</footer>

</body>
</html>
