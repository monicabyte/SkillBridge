
package com.skillbridge.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import com.skillbridge.dao.DBConnection;
import org.mindrot.jbcrypt.BCrypt;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String education = request.getParameter("education");

        if (fullName == null || email == null ||
            password == null || password.length() < 8) {

            response.sendError(400, "Please enter valid details.");
            return;
        }

        String hashedPassword =
                BCrypt.hashpw(password, BCrypt.gensalt(12));

        String sql = "INSERT INTO users "
                + "(full_name, email, password, education) "
                + "VALUES (?, ?, ?, ?)";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setString(1, fullName);
            ps.setString(2, email);
            ps.setString(3, hashedPassword);
            ps.setString(4, education);

            int result = ps.executeUpdate();

            if (result > 0) {
                response.sendRedirect("login.html?registered=true");
            }

        } catch (SQLException e) {

            if ("23000".equals(e.getSQLState())) {
                response.sendError(409, "Email already registered.");
            } else {
                e.printStackTrace();
                response.sendError(500, "Registration failed.");
            }
        }
    }
}
