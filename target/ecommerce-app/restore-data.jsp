<%@ page import="java.sql.*, com.ecommerce.util.DBConnection" %>
<%
    try (Connection conn = DBConnection.getConnection();
         Statement stmt = conn.createStatement()) {
        
        // Disable foreign key checks to truncate safely
        stmt.execute("SET FOREIGN_KEY_CHECKS = 0");
        stmt.execute("TRUNCATE TABLE products");
        stmt.execute("TRUNCATE TABLE categories");
        stmt.execute("SET FOREIGN_KEY_CHECKS = 1");

        // Insert Categories
        stmt.execute("INSERT INTO categories (id, name, description) VALUES " +
            "(1, 'Women''s Collection', 'Elegant dresses, tops, and high-fashion essentials'), " +
            "(2, 'Men''s Collection', 'Tailored suits, casual wear, and modern styles'), " +
            "(3, 'Accessories', 'Luxury footwear, designer handbags, and jewelry'), " +
            "(4, 'GenZ Trends', 'Streetwear, oversized fits, and viral fashion trends')");

        // Insert Products
        stmt.execute("INSERT INTO products (name, description, price, stock, category_id, image_url) VALUES " +
            "('Emerald Silk Evening Dress', '100% pure silk dress with elegant drape and emerald sheen.', 249.00, 25, 1, 'images/dress.png'), " +
            "('Parisian Cashmere Coat', 'Luxury wool-cashmere blend trench coat in camel beige.', 450.00, 15, 1, 'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=500&auto=format'), " +
            "('Floral Summer Jumpsuit', 'Lightweight breathable cotton jumpsuit with vibrant floral prints.', 89.00, 60, 1, 'https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?w=500&auto=format'), " +
            "('Midnight Blue Tailored Suit', 'Bespoke three-piece wool suit for the modern gentleman.', 599.99, 10, 2, 'https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=500&auto=format'), " +
            "('Oxford Slim Fit Shirt', 'Classic white cotton shirt with a sharp, tailored fit.', 75.00, 100, 2, 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=500&auto=format'), " +
            "('Urban Denim Jacket', 'Rugged vintage-wash denim jacket with copper hardware.', 120.00, 45, 2, 'images/denim.png'), " +
            "('Heritage Leather Boots', 'Hand-stitched full-grain Italian leather boots.', 185.00, 30, 3, 'images/boots.png'), " +
            "('Minimalist Gold Timepiece', 'Luxury rose gold watch with a sapphire glass face.', 299.00, 20, 3, 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=500&auto=format'), " +
            "('Quilted Designer Clutch', 'Premium vegan leather clutch with gold-tone hardware.', 145.00, 50, 3, 'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=500&auto=format'), " +
            "('Oversized Cyber-Punk Tee', 'Heavyweight cotton tee with holographic print and dropped shoulders.', 45.00, 120, 4, 'https://images.unsplash.com/photo-1521572267360-ee0c2909d518?w=500&auto=format'), " +
            "('Baggy Cargo Utility Pants', 'Wide-leg utility pants with multiple pockets and drawstring waist.', 75.00, 80, 4, 'images/utility_pants.png'), " +
            "('Retro Varsity Bomber', 'Vintage-style wool bomber jacket with contrast leather sleeves.', 110.00, 40, 4, 'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=500&auto=format'), " +
            "('Classic High-Rise Jeans', 'Durable wide-leg denim with a flattering high-waist silhouette.', 89.00, 40, 4, 'https://encrypted-tbn1.gstatic.com/shopping?q=tbn:ANd9GcS7E69rof7YSldGQD0fL9NNbrEoRh-TofAWfDDsr0bW-PgaGAfqrfMmluvHnPhUcwI_KFgIpmDo1wAB6wi4A07MofGTJlM9RIiRj1pqpb-DJbhSM5LN8HRuajRVCJE1JLrps6ACRw&usqp=CAc'), " +
            "('Satin Halter-Neck Top', 'Soft pink satin cowl neck top for day-to-night elegance.', 200.00, 10, 1, 'https://plus.unsplash.com/premium_photo-1669366530561-dabdd7e5b944?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NXx8U0FUSU4lMjBEUkVTU3xlbnwwfHwwfHx8MA%3D%3D'), " +
            "('High-Rise Utility Cargos', 'Classic olive green cargo pants with 6 pockets and an adjustable drawstring waist.', 1250.00, 25, 1, 'https://images.unsplash.com/photo-1608236547007-e2a35095aee2?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTl8fEhpZ2gtUmlzZSUyMFV0aWxpdHklMjBDYXJnb3N8ZW58MHx8MHx8fDA%3D'), " +
            "('Tailored Wool Blazer', 'Slim-fit charcoal grey blazer crafted from 100% premium Italian wool.', 2800.00, 10, 2, 'https://plus.unsplash.com/premium_photo-1763734616550-82763b313410?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTd8fFRhaWxvcmVkJTIwV29vbCUyMEJsYXplciUyMG1lbnxlbnwwfHwwfHx8MA%3D%3D'), " +
            "('Quilted Leather Crossbody', 'Designer black leather handbag with gold-tone hardware and chain strap.', 1850.00, 12, 3, 'https://images.unsplash.com/photo-1652370626085-b90be216dbc0?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTl8fFF1aWx0ZWQlMjBMZWF0aGVyJTIwQ3Jvc3Nib2R5fGVufDB8fDB8fHww'), " +
            "('Oversized Graphic Hoodie', 'Heavyweight cotton streetwear hoodie featuring a vintage-wash viral graphic.', 950.00, 40, 4, 'https://images.unsplash.com/photo-1635105864405-3e75f624d8aa?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NDB8fE92ZXJzaXplZCUyMEdyYXBoaWMlMjBIb29kaWV8ZW58MHx8MHx8fDA%3D'), " +
            "('Silk Slip Dress', 'Elegant emerald green silk midi dress with adjustable spaghetti straps.', 2100.00, 18, 1, 'https://images.unsplash.com/photo-1756483509254-3cc48a5a15b2?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjZ8fFNpbGslMjBEcmVzc3xlbnwwfHwwfHx8MA%3D%3D'), " +
            "('Linen Casual Button-Down', 'Breathable light blue linen shirt perfect for summer smart-casual looks.', 850.00, 30, 2, 'https://images.unsplash.com/photo-1740711152088-88a009e877bb?q=80&w=880&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D'), " +
            "('Retro Wide-Leg Parachute Pants', 'Baggy streetwear utility pants with cinchable ankles and contrast stitching.', 1400.00, 50, 4, 'https://images.unsplash.com/photo-1745834311248-f19d424c5398?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mjl8fHJldHJvJTIwV2lkZS1MZWclMjBQYXJhY2h1dGUlMjBQYW50c3xlbnwwfHwwfHx8MA%3D%3D'), " +
            "('Velvet Midnight Gala Gown', 'Deep navy floor-length velvet gown with a thigh-high slit and ruched bodice.', 320.00, 12, 1, 'https://images.unsplash.com/photo-1723813196516-fc9dff5f8c0d?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D'), " +
            "('Boho Crochet Maxi Skirt', 'Hand-knitted cream cotton crochet skirt with a scalloped hem and inner lining.', 115.00, 25, 1, 'https://plus.unsplash.com/premium_photo-1725914368936-4aa880caccba?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NzV8fGNyb2NoZXQlMjBza2lydCUyMGZ1bGwlMjBsZW5ndGh8ZW58MHx8MHx8fDA%3D'), " +
            "('Suede Biker Jacket', 'Premium tobacco-colored suede jacket with asymmetrical zip and silver hardware.', 275.00, 15, 2, 'https://images.unsplash.com/photo-1771259584275-7f203242de7b?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NTR8fGJpa2VyJTIwamFja2V0fGVufDB8fDB8fHww'), " +
            "('Mandarin Collar Corduroy Shirt', 'Forest green fine-wale corduroy shirt with a minimalist band collar.', 85.00, 40, 2, 'https://images.unsplash.com/photo-1592516196057-e97c164ece28?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjR8fE1hbmRhcmluJTIwQ29sbGFyJTIwQ29yZHVyb3klMjBTaShirdHxlbnwwfHwwfHx8MA%3D%3D'), " +
            "('Tortoise Shell Flat-Top Shades', 'Hand-polished acetate frames with polarized brown gradient lenses.', 160.00, 50, 3, 'https://plus.unsplash.com/premium_photo-1673757119677-6445b73a405e?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTN8fFNoYWRlc3xlbnwwfHwwfHx8MA%3D%3D'), " +
            "('Embossed Croc Ankle Boots', 'Glossy black faux-croc leather boots with a chunky architectural heel.', 210.00, 18, 3, 'https://images.unsplash.com/photo-1769038946405-c1f89366a8de?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8YW5rbGUlMjBib290c3xlbnwwfHwwfHx8MA%3D%3D'), " +
            "('Iridescent Puffer Vest', 'Cropped metallic puffer vest that shifts color in the light; water-resistant.', 95.00, 35, 4, 'https://images.unsplash.com/photo-1636529109797-0749811c4916?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTV8fHB1ZmZlciUyMHZlc3R8ZW58MHx8MHx8fDA%3D'), " +
            "('Distressed Graffiti Knit Sweater', 'Oversized distressed knit featuring street-art inspired spray paint graphics.', 78.00, 45, 4, 'https://images.unsplash.com/photo-1724716438834-1c6ed1314673?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8R3JhZmZpdGklMjBLbml0JTIwU3dlYXRlcnxlbnwwfHwwfHx8MA%3D%3D')");

        out.println("<h1>✅ Store Restored Successfully!</h1>");
        out.println("<p>All products have been reset and cleaned up.</p>");
    } catch (Exception e) {
        out.println("<h1>❌ Error</h1>");
        out.println("<pre>" + e.getMessage() + "</pre>");
    }
%>
<br><a href="home">Return to Store</a>
