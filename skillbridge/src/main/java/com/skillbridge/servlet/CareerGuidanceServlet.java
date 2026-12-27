
package com.skillbridge.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.skillbridge.dao.DBConnection;
import com.skillbridge.ai.CareerAIService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/career-guidance")
public class CareerGuidanceServlet extends HttpServlet {

    private final CareerAIService careerAIService =
            new CareerAIService();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("userId") == null) {

            response.sendRedirect("login.html");
            return;
        }

        String interest = request.getParameter("interest");
        String education = request.getParameter("education");
        String workStyle = request.getParameter("workStyle");

        if (interest == null || education == null ||
            workStyle == null ||
            interest.isBlank() || education.isBlank() ||
            workStyle.isBlank()) {

            response.sendError(400,
                    "Please complete all assessment fields.");
            return;
        }

        String career;
        String description;
        String skills;

        switch (interest) {

            case "Software Development":
                career = "Software Developer";
                description = "Design and develop software applications.";
                skills = "Java, OOP, SQL, Data Structures";
                break;

            case "Data Science":
                career = "Data Analyst / Data Scientist";
                description = "Work with data to discover useful insights.";
                skills = "Python, SQL, Statistics, Data Visualization";
                break;

            case "Web Development":
                career = "Web Developer";
                description = "Build interactive and responsive websites.";
                skills = "HTML, CSS, JavaScript, Java";
                break;

            case "Cybersecurity":
                career = "Cybersecurity Analyst";
                description = "Help protect systems and digital information.";
                skills = "Networking, Security Fundamentals, Linux";
                break;

            case "Cloud Computing":
                career = "Cloud Engineer";
                description = "Work with cloud infrastructure and services.";
                skills = "Cloud Fundamentals, Linux, Networking";
                break;

            case "Business Analytics":
                career = "Business Analyst";
                description = "Use data to support business decisions.";
                skills = "SQL, Excel, Power BI, Communication";
                break;

            default:
                response.sendError(400, "Invalid career interest.");
                return;
        }

        // Prepare the career guidance service.
        String serviceStatus =
                careerAIService.generateCareerGuidance(
                        interest, education, workStyle);

        int userId = (Integer) session.getAttribute("userId");

        String sql = "INSERT INTO career_assessments "
                   + "(user_id, interest, education, work_style, recommended_career) "
                   + "VALUES (?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.setString(2, interest);
            ps.setString(3, education);
            ps.setString(4, workStyle);
            ps.setString(5, career);

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(500,
                    "Unable to save career assessment.");
            return;
        }

        request.setAttribute("career", career);
        request.setAttribute("description", description);
        request.setAttribute("skills", skills);
        request.setAttribute("education", education);
        request.setAttribute("workStyle", workStyle);
        request.setAttribute("serviceStatus", serviceStatus);

        request.getRequestDispatcher("career-result.jsp")
               .forward(request, response);
    }
}
