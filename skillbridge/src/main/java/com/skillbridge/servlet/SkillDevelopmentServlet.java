
package com.skillbridge.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.skillbridge.dao.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/skill-development")
public class SkillDevelopmentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("userId") == null) {

            response.sendRedirect("login.html");
            return;
        }

        int userId = ((Number) session.getAttribute("userId")).intValue();

        List<Map<String, String>> skills = new ArrayList<>();

        String sql =
            "SELECT s.skill_id, s.skill_name, s.category, " +
            "COALESCE(us.proficiency_level, 0) AS progress_level " +
            "FROM skills s " +
            "LEFT JOIN user_skills us " +
            "ON s.skill_id = us.skill_id AND us.user_id = ? " +
            "ORDER BY s.category, s.skill_name";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Map<String, String> skill = new HashMap<>();

                    skill.put("skillId",
                        String.valueOf(rs.getInt("skill_id")));

                    skill.put("skillName",
                        rs.getString("skill_name"));

                    skill.put("category",
                        rs.getString("category"));

                    skill.put("progressLevel",
                        String.valueOf(rs.getInt("progress_level")));

                    skills.add(skill);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();

            response.sendError(500,
                "Unable to load skills. Please try again.");
            return;
        }

        request.setAttribute("skills", skills);

        request.getRequestDispatcher("skill-development.jsp")
               .forward(request, response);
    }
}
