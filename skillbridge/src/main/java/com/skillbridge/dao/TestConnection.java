package com.skillbridge.dao;

import java.sql.Connection;

public class TestConnection {

    public static void main(String[] args) {

        try (Connection connection = DBConnection.getConnection()) {

            if (connection != null) {
                System.out.println("SkillBridge Database Connected!");
            } else {
                System.out.println("Connection Failed!");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}