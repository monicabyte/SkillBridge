package com.skillbridge.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String URL =
        "jdbc:mysql://localhost:3306/skillbridge_db";

    private static final String USER = "skillbridge_user";

    private static final String PASSWORD = "YOUR_DB_PASSWORD";

    public static Connection getConnection() {

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            return DriverManager.getConnection(URL, USER, PASSWORD);

        } catch (ClassNotFoundException e) {

            throw new RuntimeException(
                "MySQL JDBC Driver not found!", e
            );

        } catch (SQLException e) {

            System.out.println("Database Connection Failed!");
            throw new RuntimeException("MySQL Connection Error", e);
        }
    }
}