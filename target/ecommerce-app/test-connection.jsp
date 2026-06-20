<%@ page import="java.sql.*, com.ecommerce.util.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Database Connection Test</title>
    <style>
        body { font-family: sans-serif; padding: 2rem; }
        .success { color: green; font-weight: bold; }
        .error { color: red; font-weight: bold; }
        .info { background: #f0f0f0; padding: 1rem; border-radius: 8px; margin-top: 1rem; }
    </style>
</head>
<body>
    <h1>Database Connection Test</h1>
    <%
        try (Connection conn = DBConnection.getConnection()) {
            out.println("<p class='success'>✅ Connection Successful!</p>");
            out.println("<p>Database: " + conn.getCatalog() + "</p>");
            
            // Check categories
            try (Statement stmt = conn.createStatement();
                 ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM categories")) {
                if (rs.next()) {
                    out.println("<p>Categories Found: <strong>" + rs.getInt(1) + "</strong></p>");
                }
            }

            // Check products
            try (Statement stmt = conn.createStatement();
                 ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM products")) {
                if (rs.next()) {
                    out.println("<p>Products Found: <strong>" + rs.getInt(1) + "</strong></p>");
                }
            }
            
            // Show first 5 products
            out.println("<div class='info'><h3>Sample Products:</h3><ul>");
            try (Statement stmt = conn.createStatement();
                 ResultSet rs = stmt.executeQuery("SELECT name, price FROM products LIMIT 5")) {
                while (rs.next()) {
                    out.println("<li>" + rs.getString("name") + " - $" + rs.getDouble("price") + "</li>");
                }
            }
            out.println("</ul></div>");

        } catch (Exception e) {
            out.println("<p class='error'>❌ Connection Failed!</p>");
            out.println("<pre style='color:red;'>" + e.getMessage() + "</pre>");
            out.println("<p>Check your <strong>DBConnection.java</strong> credentials.</p>");
        }
    %>
    <br><a href="home">Back to Store</a>
</body>
</html>
