package com.ecommerce.util;

import com.ecommerce.util.DBConnection;
import java.sql.Connection;
import java.sql.Statement;

public class WipeData {
    public static void main(String[] args) {
        System.out.println("Attempting to wipe duplicate data...");
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement()) {
            
            stmt.executeUpdate("SET FOREIGN_KEY_CHECKS = 0");
            stmt.executeUpdate("TRUNCATE TABLE products");
            stmt.executeUpdate("TRUNCATE TABLE categories");
            stmt.executeUpdate("SET FOREIGN_KEY_CHECKS = 1");
            
            System.out.println("SUCCESS: Database tables cleared.");
        } catch (Exception e) {
            System.err.println("ERROR: Could not wipe data.");
            e.printStackTrace();
        }
    }
}
