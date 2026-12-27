
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.ResultSet" %>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.html");
        return;
    }

    ResultSet assessments =
        (ResultSet) request.getAttribute("assessments");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Career History | SkillBridge</title>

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
    margin-bottom: 35px;
    flex-wrap: wrap;
}

.header h1 {
    font-size: 30px;
    font-weight: 800;
    letter-spacing: -1px;
}

.header p {
    color: var(--muted);
    margin-top: 9px;
    font-size: 14px;
}

.back-btn {
    text-decoration: none;
    color: #0B0B0D;
    background: var(--gold);
    padding: 13px 20px;
    border-radius: 8px;
    font-size: 13px;
    font-weight: 700;
    transition: 0.3s;
}

.back-btn:hover {
    background: var(--gold-light);
    transform: translateY(-2px);
}

.history-card {
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 15px;
    padding: 28px;
    overflow-x: auto;
}

.history-heading {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 12px;
    margin-bottom: 25px;
    flex-wrap: wrap;
}

.history-heading h2 {
    font-size: 20px;
    color: var(--gold-light);
}

.history-tag {
    color: var(--gold);
    background: rgba(212,175,117,0.10);
    border: 1px solid rgba(212,175,117,0.25);
    border-radius: 20px;
    padding: 7px 13px;
    font-size: 10px;
    font-weight: 700;
    letter-spacing: 1px;
}

table {
    width: 100%;
    border-collapse: collapse;
    min-width: 750px;
}

thead th {
    color: var(--gold);
    text-align: left;
    padding: 16px 15px;
    background: #202023;
    font-size: 11px;
    font-weight: 700;
    letter-spacing: 0.7px;
    text-transform: uppercase;
    border-bottom: 1px solid var(--border);
}

tbody td {
    padding: 17px 15px;
    border-bottom: 1px solid var(--border);
    color: #D5D0C7;
    font-size: 13px;
    line-height: 1.6;
}

tbody tr:hover td {
    background: #202023;
}

.career {
    color: var(--gold-light);
    font-weight: 700;
}

.empty {
    text-align: center;
    padding: 55px 15px;
}

.empty h3 {
    color: var(--gold-light);
    font-size: 19px;
    margin-bottom: 12px;
}

.empty p {
    color: var(--muted);
    font-size: 13px;
    line-height: 1.7;
}

.empty-icon {
    font-size: 34px;
    color: var(--gold);
    margin-bottom: 17px;
}

.footer {
    margin-top: 28px;
    padding-top: 20px;
    border-top: 1px solid var(--border);
    color: var(--muted);
    font-size: 11px;
    text-align: center;
    letter-spacing: 1px;
}

@media(max-width: 600px) {
    body {
        padding: 20px 12px;
    }

    .header {
        align-items: flex-start;
        flex-direction: column;
    }

    .header h1 {
        font-size: 25px;
    }

    .history-card {
        padding: 18px;
    }
}
</style>
</head>

<body>

<div class="container">

    <div class="header">
        <div>
            <h1>My Career History</h1>
            <p>Track your previous career assessments and recommendations.</p>
        </div>

        <a href="dashboard.jsp" class="back-btn">
            ← Dashboard
        </a>
    </div>

    <div class="history-card">

        <div class="history-heading">
            <h2>Previous Assessments</h2>
            <span class="history-tag">ASSESSMENT RECORDS</span>
        </div>

        <%
            boolean hasRecords = false;

            if (assessments != null) {
        %>

        <table>
            <thead>
                <tr>
                    <th>Interest</th>
                    <th>Education</th>
                    <th>Work Style</th>
                    <th>Recommended Career</th>
                    <th>Date</th>
                </tr>
            </thead>

            <tbody>

            <%
                while (assessments.next()) {
                    hasRecords = true;
            %>

                <tr>
                    <td><%= assessments.getString("interest") %></td>
                    <td><%= assessments.getString("education") %></td>
                    <td><%= assessments.getString("work_style") %></td>
                    <td class="career">
                        <%= assessments.getString("recommended_career") %>
                    </td>
                    <td><%= assessments.getTimestamp("created_at") %></td>
                </tr>

            <%
                }
            %>

            </tbody>
        </table>

        <%
            }

            if (!hasRecords) {
        %>

            <div class="empty">
                <div class="empty-icon">◇</div>
                <h3>No Career Assessments Yet</h3>
                <p>Complete your first career assessment to see your history here.</p>
            </div>

        <%
            }
        %>

    </div>

    <div class="footer">
        SKILLBRIDGE | YOUR CAREER JOURNEY, ALL IN ONE PLACE
    </div>

</div>

</body>
</html>
