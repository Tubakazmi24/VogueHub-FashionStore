package com.ecommerce.util;

import java.sql.Connection;
import java.sql.SQLException;

public class ConnectionTest {
    public static void main(String[] args) {
        System.out.println("Testing Database Connection...");
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null && !conn.isClosed()) {
                System.out.println("-------------------------------------------");
                System.out.println("SUCCESS: Connected to MySQL successfully!");
                System.out.println("Database: " + conn.getCatalog());
                System.out.println("-------------------------------------------");
            } else {
                System.out.println("FAILURE: Connection object is null or closed.");
            }
        } catch (SQLException e) {
            System.err.println("-------------------------------------------");
            System.err.println("ERROR: Connection failed!");
            System.err.println("Message: " + e.getMessage());
            System.err.println("Vendor Code: " + e.getErrorCode());
            System.err.println("SQL State: " + e.getSQLState());
            System.err.println("-------------------------------------------");
            e.printStackTrace();
        }
    }
}
