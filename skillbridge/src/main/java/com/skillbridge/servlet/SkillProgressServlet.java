
package com.skillbridge.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.skillbridge.dao.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/skill-progress")
public class SkillProgressServlet extends HttpServlet {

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

        int userId = (Integer) session.getAttribute("userId");

        try {
            int skillId = Integer.parseInt(
                request.getParameter("skillId")
            );

            int level = Integer.parseInt(
                request.getParameter("proficiencyLevel")
            );

            if (skillId <= 0 || level < 0 || level > 2) {
                response.sendError(400, "Invalid skill progress.");
                return;
            }

            String sql =
                "INSERT INTO user_skills " +
                "(user_id, skill_id, proficiency_level) " +
                "VALUES (?, ?, ?) " +
                "ON DUPLICATE KEY UPDATE " +
                "proficiency_level = VALUES(proficiency_level)";

            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setInt(1, userId);
                ps.setInt(2, skillId);
                ps.setInt(3, level);

                ps.executeUpdate();
            }

            response.sendRedirect("skill-development");

        } catch (NumberFormatException e) {
            response.sendError(400, "Invalid progress information.");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(500, "Unable to save skill progress.");
        }
    }
}
