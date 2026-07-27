package com.disaster.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    private static final String URL =
            "jdbc:mysql://localhost:3306/disaster_alert_system";

    private static final String USERNAME =
            "root";

    private static final String PASSWORD =
            "";

    public static Connection getConnection() {

        Connection connection = null;

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            connection = DriverManager.getConnection(
                    URL,
                    USERNAME,
                    PASSWORD
            );

        } catch (Exception e) {

            System.out.println("Database Connection Error");
            e.printStackTrace();
        }

        return connection;
    }
}