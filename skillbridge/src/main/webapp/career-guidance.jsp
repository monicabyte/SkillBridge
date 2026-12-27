
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.html");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Career Guidance | SkillBridge</title>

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
    min-height: 100vh;
    background:
        radial-gradient(circle at top right, #292116 0%, transparent 30%),
        #0B0B0D;
    color: #F5F1E8;
}

header {
    padding: 20px 7%;
    background: #111113;
    border-bottom: 1px solid #34302A;
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 15px;
}

.logo {
    color: #D4AF75;
    font-size: 25px;
    font-weight: 800;
    letter-spacing: 1px;
}

.back {
    display: inline-block;
    padding: 13px 22px;
    background: linear-gradient(135deg, #E8CCA0, #A98550);
    color: #0B0B0D;
    text-decoration: none;
    font-size: 13px;
    font-weight: 700;
    border-radius: 10px;
    transition: 0.3s;
}

.back:hover {
    transform: translateY(-2px);
    box-shadow: 0 6px 18px rgba(212,175,117,0.2);
    color: #0B0B0D;
}

main {
    max-width: 900px;
    margin: 55px auto;
    padding: 0 22px;
}

.heading {
    margin-bottom: 35px;
}

.heading small {
    color: #D4AF75;
    letter-spacing: 3px;
    font-size: 11px;
    font-weight: 700;
}

.heading h1 {
    font-size: 36px;
    margin: 16px 0;
    color: #F5F1E8;
    font-weight: 800;
}

.heading p {
    color: #A7A29A;
    line-height: 1.8;
    font-size: 14px;
    max-width: 650px;
}

.form-card {
    background: #171719;
    border: 1px solid #51432F;
    border-radius: 17px;
    padding: 38px;
    box-shadow: 0 15px 45px rgba(0,0,0,0.3);
}

.form-card h2 {
    font-size: 21px;
    margin-bottom: 10px;
    color: #F5F1E8;
}

.description {
    color: #A7A29A;
    font-size: 13px;
    line-height: 1.7;
    margin-bottom: 30px;
}

label {
    display: block;
    margin: 24px 0 10px;
    color: #E8CCA0;
    font-size: 13px;
    font-weight: 600;
}

select {
    width: 100%;
    padding: 15px;
    background: #0B0B0D;
    color: #F5F1E8;
    border: 1px solid #34302A;
    border-radius: 9px;
    outline: none;
    font-size: 13px;
    cursor: pointer;
    transition: 0.3s;
}

select:focus {
    border-color: #D4AF75;
    box-shadow: 0 0 0 3px rgba(212,175,117,0.10);
}

select option {
    background: #171719;
    color: #F5F1E8;
}

button[type="submit"] {
    margin-top: 32px;
    padding: 15px 25px;
    width: 100%;
    border: none;
    border-radius: 9px;
    background: linear-gradient(135deg, #E8CCA0, #A98550);
    color: #0B0B0D;
    font-size: 14px;
    font-weight: 700;
    cursor: pointer;
    transition: 0.3s;
}

button[type="submit"]:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 22px rgba(212,175,117,0.2);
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
        margin: 35px auto;
    }

    .form-card {
        padding: 24px;
    }

    .heading h1 {
        font-size: 28px;
    }

    header {
        padding: 18px 20px;
    }

    .logo {
        font-size: 21px;
    }

    .back {
        padding: 11px 15px;
        font-size: 12px;
    }
}
</style>
</head>

<body>

<header>
    <div class="logo">SkillBridge.</div>
    <a href="dashboard.jsp" class="back">← Dashboard</a>
</header>

<main>

    <section class="heading">
        <small>CAREER DISCOVERY</small>
        <h1>Find Your Career Path</h1>
        <p>
            Discover career opportunities that match your interests,
            educational background and professional goals.
        </p>
    </section>

    <section class="form-card">

        <h2>Career Interest Assessment</h2>

        <p class="description">
            Tell us what interests you. We'll use your answers
            to identify suitable career paths.
        </p>

        <form action="career-guidance" method="post">

            <label for="interest">1. Which area interests you most?</label>

            <select id="interest" name="interest" required>
                <option value="">Select your interest</option>
                <option value="Software Development">Software Development</option>
                <option value="Data Science">Data Science</option>
                <option value="Web Development">Web Development</option>
                <option value="Cybersecurity">Cybersecurity</option>
                <option value="Cloud Computing">Cloud Computing</option>
                <option value="Business Analytics">Business Analytics</option>
            </select>

            <label for="education">2. What is your education level?</label>

            <select id="education" name="education" required>
                <option value="">Select your education</option>
                <option value="Undergraduate">Undergraduate</option>
                <option value="Graduate">Graduate</option>
                <option value="Postgraduate">Postgraduate</option>
                <option value="Other">Other</option>
            </select>

            <label for="workStyle">3. What type of work do you prefer?</label>

            <select id="workStyle" name="workStyle" required>
                <option value="">Select your preference</option>
                <option value="Problem Solving">Problem Solving</option>
                <option value="Creative Work">Creative Work</option>
                <option value="Working with Data">Working with Data</option>
                <option value="Building Applications">Building Applications</option>
                <option value="Research and Analysis">Research and Analysis</option>
            </select>

            <button type="submit">Discover My Career Path →</button>

        </form>

    </section>

</main>

<footer>
    © 2026 SkillBridge. Build skills. Shape your future.
</footer>

</body>
</html>
