package com.todo.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String URL = getEnvOrDefault(
            "TODO_DB_URL",
            "jdbc:oracle:thin:@localhost:1521/XEPDB1"
    );
    private static final String USERNAME = getEnvOrDefault("TODO_DB_USERNAME", "todo_user");
    private static final String PASSWORD = getEnvOrDefault("TODO_DB_PASSWORD", "todo_password");

    static {
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("Oracle JDBC Driver not found", e);
        }
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USERNAME, PASSWORD);
    }

    private static String getEnvOrDefault(String name, String defaultValue) {
        String value = System.getenv(name);
        return value == null || value.isBlank() ? defaultValue : value;
    }
}
