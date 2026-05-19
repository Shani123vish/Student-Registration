package com.student.db;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * DBConnection.java
 * -----------------
 * Utility class that provides a JDBC Connection to MySQL.
 *
 *  STEP: Change USER and PASSWORD to match your MySQL setup.
 */
public class DBConnection {

    // ── Change these 3 values to match your MySQL setup ─────────────────────
    private static final String URL      = "jdbc:mysql://localhost:3306/student_db"
                                         + "?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
    private static final String USER     = "root";   // your MySQL username
    private static final String PASSWORD = "Shani.com1 ";       // your MySQL password

    // Load MySQL driver once when class is first used
    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new ExceptionInInitializerError(
                "MySQL JDBC Driver not found!\n" +
                "Make sure mysql-connector-j.jar is in WEB-INF/lib/\n" + e.getMessage()
            );
        }
    }

    /**
     * Returns a fresh Connection to the database.
     * Always close it after use — use try-with-resources.
     */
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}