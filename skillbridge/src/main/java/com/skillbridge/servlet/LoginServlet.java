
package com.skillbridge.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.skillbridge.dao.DBConnection;
import org.mindrot.jbcrypt.BCrypt;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        String sql = "SELECT user_id, full_name, password "
                   + "FROM users WHERE email = ?";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setString(1, email);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    String storedHash = rs.getString("password");

                    if (BCrypt.checkpw(password, storedHash)) {

                        HttpSession session = request.getSession();
                        session.setAttribute(
                            "userId", rs.getInt("user_id")
                        );
                        session.setAttribute(
                            "fullName", rs.getString("full_name")
                        );

                        response.sendRedirect("dashboard.jsp");

                    } else {
                        response.sendError(
                            HttpServletResponse.SC_UNAUTHORIZED,
                            "Invalid email or password."
                        );
                    }

                } else {
                    response.sendError(
                        HttpServletResponse.SC_UNAUTHORIZED,
                        "Invalid email or password."
                    );
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(
                HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                "Login failed. Please try again."
            );
        }
    }
}
