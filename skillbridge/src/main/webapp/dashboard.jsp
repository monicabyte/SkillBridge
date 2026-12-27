
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.html");
        return;
    }

    String fullName = (String) session.getAttribute("fullName");

    if (fullName == null || fullName.trim().isEmpty()) {
        fullName = "Learner";
    }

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

<title>SkillBridge | Dashboard</title>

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
    background: #0B0B0D;
    color: #F5F1E8;
    min-height: 100vh;
}

.layout {
    display: flex;
    min-height: 100vh;
}

/* SIDEBAR */

.sidebar {
    width: 255px;
    flex-shrink: 0;
    background: #111113;
    border-right: 1px solid #292621;
    padding: 32px 20px;
    display: flex;
    flex-direction: column;
}

.logo {
    font-size: 25px;
    font-weight: 800;
    color: #D4AF75;
    margin-bottom: 55px;
}

.logo span {
    color: #F5F1E8;
}

.menu-title {
    color: #827C72;
    font-size: 11px;
    font-weight: 700;
    letter-spacing: 1.7px;
    margin: 10px 12px 17px;
}

.nav-link {
    display: block;
    padding: 14px;
    color: #A7A29A;
    text-decoration: none;
    border-radius: 9px;
    margin-bottom: 9px;
    font-size: 13px;
    transition: 0.3s;
}

.nav-link.active,
.nav-link:hover {
    background: #27231D;
    color: #E8CCA0;
    border-left: 3px solid #D4AF75;
}

.sidebar-bottom {
    margin-top: auto;
}

.logout {
    display: block;
    padding: 14px;
    text-align: center;
    color: #E5B5A9;
    background: #251A18;
    border: 1px solid #392622;
    border-radius: 9px;
    text-decoration: none;
    font-size: 13px;
    transition: 0.3s;
}

.logout:hover {
    background: #392522;
}

/* MAIN CONTENT */

.main {
    flex: 1;
    min-width: 0;
    padding: 38px 5%;
}

.topbar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 38px;
    gap: 15px;
}

.topbar p {
    color: #A7A29A;
    font-size: 12px;
    letter-spacing: 1px;
}

.profile {
    display: flex;
    align-items: center;
    gap: 12px;
    font-size: 13px;
}

.avatar {
    width: 43px;
    height: 43px;
    border-radius: 50%;
    background: linear-gradient(135deg, #D4AF75, #A98550);
    color: #0B0B0D;
    display: grid;
    place-items: center;
    font-weight: 800;
}

/* WELCOME SECTION */

.welcome {
    background: linear-gradient(120deg, #211D17, #171719, #242018);
    border: 1px solid #51432D;
    border-radius: 18px;
    padding: 45px;
    margin-bottom: 38px;
}

.welcome small {
    color: #D4AF75;
    font-weight: 700;
    letter-spacing: 1.8px;
    font-size: 11px;
}

.welcome h1 {
    font-size: clamp(26px, 4vw, 38px);
    margin: 17px 0;
    line-height: 1.4;
}

.welcome h1 span {
    color: #D4AF75;
}

.welcome p {
    color: #B7B0A4;
    line-height: 1.9;
    max-width: 590px;
    font-size: 14px;
}

/* SECTION HEADING */

.section-heading {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 23px;
    gap: 12px;
}

.section-heading h2 {
    font-size: 21px;
    color: #F5F1E8;
}

.section-heading p {
    color: #827C72;
    font-size: 10px;
    letter-spacing: 1px;
}

/* CARDS */

.cards {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 20px;
}

.card {
    display: block;
    background: #171719;
    border: 1px solid #302C25;
    padding: 29px;
    border-radius: 15px;
    transition: 0.3s;
    text-decoration: none;
    color: inherit;
}

.card:hover {
    transform: translateY(-5px);
    border-color: #D4AF75;
    background: #201D18;
}

.card-icon {
    width: 47px;
    height: 47px;
    display: grid;
    place-items: center;
    background: #302719;
    color: #D4AF75;
    border: 1px solid #51432D;
    border-radius: 12px;
    font-size: 22px;
    margin-bottom: 21px;
}

.card h3 {
    font-size: 17px;
    margin-bottom: 12px;
    color: #F5F1E8;
}

.card p {
    color: #A7A29A;
    font-size: 13px;
    line-height: 1.9;
}

/* FOOTER */

footer {
    margin-top: 48px;
    padding: 22px 0;
    border-top: 1px solid #302C25;
    color: #827C72;
    font-size: 12px;
    text-align: center;
}

/* RESPONSIVE */

@media (max-width: 750px) {
    .sidebar {
        width: 200px;
        padding: 25px 13px;
    }

    .main {
        padding: 25px 20px;
    }

    .welcome {
        padding: 30px;
    }
}

@media (max-width: 560px) {
    .layout {
        flex-direction: column;
    }

    .sidebar {
        width: 100%;
        padding: 18px;
    }

    .logo {
        margin-bottom: 20px;
    }

    .sidebar-bottom {
        margin-top: 12px;
    }

    .main {
        padding: 23px 16px;
    }

    .cards {
        grid-template-columns: 1fr;
    }

    .topbar {
        flex-wrap: wrap;
    }

    .welcome {
        padding: 27px 20px;
    }

    .section-heading {
        align-items: flex-start;
        flex-direction: column;
    }
}
</style>
</head>

<body>

<div class="layout">

    <aside class="sidebar">

        <div class="logo">Skill<span>Bridge.</span></div>

        <p class="menu-title">WORKSPACE</p>

        <a href="dashboard.jsp" class="nav-link active">
            ◈ &nbsp; Dashboard
        </a>

        <a href="career-guidance.jsp" class="nav-link">
            ◇ &nbsp; Career Guidance
        </a>

        <a href="skill-development" class="nav-link">
            ✧ &nbsp; Skill Development
        </a>

        <a href="learning-roadmap.jsp" class="nav-link">
            ▤ &nbsp; Learning Roadmap
        </a>

        <a href="career-history" class="nav-link">
            ◷ &nbsp; My Career History
        </a>

        <div class="sidebar-bottom">
            <a href="logout" class="logout">
                ↪ &nbsp; Logout
            </a>
        </div>

    </aside>

    <main class="main">

        <div class="topbar">

            <p>YOUR PERSONAL CAREER WORKSPACE</p>

            <div class="profile">
                <div class="avatar">
                    <%= safeName.substring(0, 1).toUpperCase() %>
                </div>

                <strong><%= safeName %></strong>
            </div>

        </div>

        <section class="welcome">

            <small>WELCOME TO SKILLBRIDGE</small>

            <h1>
                Welcome back,<br>
                <span><%= safeName %></span>!
            </h1>

            <p>
                Your journey towards a successful career starts here.
                Discover opportunities, develop essential skills
                and build your future with confidence.
            </p>

        </section>

        <div class="section-heading">
            <h2>Explore Your Workspace</h2>
            <p>YOUR NEXT STEP STARTS HERE</p>
        </div>

        <section class="cards">

            <a href="career-guidance.jsp" class="card">
                <div class="card-icon">✧</div>
                <h3>Career Guidance</h3>
                <p>
                    Explore career paths based on your interests,
                    strengths and professional goals.
                </p>
            </a>

            <a href="skill-development" class="card">
                <div class="card-icon">◈</div>
                <h3>Skill Development</h3>
                <p>
                    Identify essential industry skills and
                    strengthen your technical knowledge.
                </p>
            </a>

            <a href="learning-roadmap.jsp" class="card">
                <div class="card-icon">▤</div>
                <h3>Learning Roadmap</h3>
                <p>
                    Follow a structured learning journey
                    and work towards your career objectives.
                </p>
            </a>

            <a href="career-history" class="card">
                <div class="card-icon">◷</div>
                <h3>My Career History</h3>
                <p>
                    View your previous career assessments
                    and saved recommendations.
                </p>
            </a>

        </section>

        <footer>
            © 2026 SkillBridge. Empowering your career journey.
        </footer>

    </main>

</div>

</body>
</html>
