package com.ecommerce.util;

import com.ecommerce.util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Statement;

public class PopulateData {
    public static void main(String[] args) {
        System.out.println("Converting database to Premium Fashion Store...");
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement()) {
            
            // Clear existing data
            stmt.executeUpdate("SET FOREIGN_KEY_CHECKS = 0");
            stmt.executeUpdate("TRUNCATE TABLE products");
            stmt.executeUpdate("TRUNCATE TABLE categories");
            stmt.executeUpdate("SET FOREIGN_KEY_CHECKS = 1");

            // Insert Fashion Categories
            stmt.executeUpdate("INSERT INTO categories (id, name, description) VALUES " +
                "(1, 'Women''s Collection', 'Elegant dresses, tops, and high-fashion essentials'), " +
                "(2, 'Men''s Collection', 'Tailored suits, casual wear, and modern styles'), " +
                "(3, 'Accessories & Shoes', 'Luxury footwear, designer handbags, and jewelry'), " +
                "(4, 'GenZ Trends', 'Streetwear, oversized fits, and viral fashion trends')");

            // Insert Fashion Products
            String sql = "INSERT INTO products (name, description, price, stock, category_id, image_url) VALUES (?, ?, ?, ?, ?, ?)";
            try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                
                // Women's Wear
                add(pstmt, "Emerald Silk Evening Dress", "100% pure silk dress with elegant drape and emerald sheen.", 249.00, 25, 1, "images/dress.png");
                add(pstmt, "Parisian Cashmere Coat", "Luxury wool-cashmere blend trench coat in camel beige.", 450.00, 15, 1, "https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=500&auto=format");
                add(pstmt, "Floral Summer Jumpsuit", "Lightweight breathable cotton jumpsuit with vibrant floral prints.", 89.00, 60, 1, "https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?w=500&auto=format");
                
                // Men's Wear
                add(pstmt, "Midnight Blue Tailored Suit", "Bespoke three-piece wool suit for the modern gentleman.", 599.99, 10, 2, "https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=500&auto=format");
                add(pstmt, "Oxford Slim Fit Shirt", "Classic white cotton shirt with a sharp, tailored fit.", 75.00, 100, 2, "https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=500&auto=format");
                add(pstmt, "Urban Denim Jacket", "Rugged vintage-wash denim jacket with copper hardware.", 120.00, 45, 2, "https://images.unsplash.com/photo-1576905341935-42289659b8bc?w=500&auto=format");

                // Accessories & Shoes
                add(pstmt, "Heritage Leather Boots", "Hand-stitched full-grain Italian leather boots.", 185.00, 30, 3, "images/boots.png");
                add(pstmt, "Minimalist Gold Timepiece", "Luxury rose gold watch with a sapphire glass face.", 299.00, 20, 3, "https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=500&auto=format");
                add(pstmt, "Quilted Designer Clutch", "Premium vegan leather clutch with gold-tone hardware.", 145.00, 50, 3, "https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=500&auto=format");

                // GenZ Trends
                add(pstmt, "Oversized Cyber-Punk Tee", "Heavyweight cotton tee with holographic print and dropped shoulders.", 45.00, 120, 4, "https://images.unsplash.com/photo-1521572267360-ee0c2909d518?w=500&auto=format");
                add(pstmt, "Baggy Cargo Utility Pants", "Wide-leg utility pants with multiple pockets and drawstring waist.", 75.00, 80, 4, "https://images.unsplash.com/photo-1621072156002-e2fcced0b170?w=500&auto=format");
                add(pstmt, "Retro Varsity Bomber", "Vintage-style wool bomber jacket with contrast leather sleeves.", 110.00, 40, 4, "https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=500&auto=format");
            }
            
            System.out.println("SUCCESS: Fashion Store data populated!");
        } catch (Exception e) {
            System.err.println("ERROR: Could not populate fashion data.");
            e.printStackTrace();
        }
    }

    private static void add(PreparedStatement pstmt, String n, String d, double p, int s, int c, String i) throws Exception {
        pstmt.setString(1, n);
        pstmt.setString(2, d);
        pstmt.setDouble(3, p);
        pstmt.setInt(4, s);
        pstmt.setInt(5, c);
        pstmt.setString(6, i);
        pstmt.executeUpdate();
    }
}
