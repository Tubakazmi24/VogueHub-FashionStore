<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.ecommerce.model.*, java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Wishlist | VogueHub</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
    <style>
        :root {
            --primary: #ff3f6c;
            --secondary: #e73961;
            --bg: #f5f5f6;
            --white: #ffffff;
            --text-dark: #282c3f;
            --text-muted: #696b79;
            --border: #eaeaec;
        }

        body {
            font-family: 'Outfit', sans-serif;
            background: var(--bg);
            color: var(--text-dark);
            min-height: 100vh;
            padding-bottom: 4rem;
            overflow-x: hidden;
            position: relative;
        }

        /* Animated Background Shapes */
        body::before, body::after {
            content: '';
            position: absolute;
            width: 300px;
            height: 300px;
            border-radius: 50%;
            background: linear-gradient(var(--primary), #ffffff);
            opacity: 0.1;
            z-index: -1;
            animation: float 15s infinite alternate ease-in-out;
        }
        body::after {
            right: -100px;
            top: 20%;
            width: 400px;
            height: 400px;
            animation-delay: -5s;
        }

        @keyframes float {
            0% { transform: translate(0, 0) rotate(0deg); }
            100% { transform: translate(50px, 100px) rotate(360deg); }
        }

        .wishlist-container {
            max-width: 1200px;
            margin: 4rem auto;
            padding: 0 4%;
            position: relative;
        }

        .wishlist-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 2.5rem;
            margin-top: 3rem;
        }

        .wishlist-item {
            position: relative;
            background: rgba(255, 255, 255, 0.7);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.5);
            border-radius: 16px;
            padding: 1.2rem;
            transition: 0.4s cubic-bezier(0.4, 0, 0.2, 1);
            box-shadow: 0 10px 25px rgba(0,0,0,0.05);
        }

        .wishlist-item:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 35px rgba(255, 63, 108, 0.1);
            background: rgba(255, 255, 255, 0.9);
        }

        .remove-wish {
            position: absolute;
            top: 20px;
            right: 20px;
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(5px);
            width: 32px;
            height: 32px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            text-decoration: none;
            color: var(--text-muted);
            font-weight: 700;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            transition: 0.3s;
            z-index: 10;
        }

        .remove-wish:hover {
            color: var(--primary);
            transform: rotate(90deg);
            background: white;
        }
    </style>
<body>
    <header>
        <div class="logo" onclick="location.href='home'">VogueHub</div>
        <nav class="main-nav">
            <ul>
                <li><a href="home" class="nav-link">HOME</a></li>
                <li><a href="cart" class="nav-link">CART</a></li>
            </ul>
        </nav>
    </header>

    <main class="wishlist-container animate">
        <h1>My Wishlist ❤️</h1>
        <p style="color: var(--text-muted);">Save the items you love for later.</p>

        <div class="wishlist-grid">
            <% 
                List<Product> wishlist = (List<Product>) session.getAttribute("wishlist");
                if (wishlist != null && !wishlist.isEmpty()) {
                    for (Product p : wishlist) {
                        String imgPath = p.getImageUrl();
                        if (imgPath != null && !imgPath.startsWith("http")) {
                            imgPath = request.getContextPath() + "/" + imgPath;
                        }
            %>
                <div class="wishlist-item animate">
                    <a href="remove-from-wishlist?id=<%= p.getId() %>" class="remove-wish">✕</a>
                    <img src="<%= imgPath %>" alt="<%= p.getName() %>" style="width: 100%; height: 280px; object-fit: cover; border-radius: 8px; margin-bottom: 1rem;">
                    <h3><%= p.getName() %></h3>
                    <p class="price-tag" style="margin: 0.5rem 0;">$<%= String.format("%.2f", p.getPrice()) %></p>
                    <a href="add-to-cart?id=<%= p.getId() %>" class="btn-primary" style="display: block; text-align: center; margin-top: 1rem; text-decoration: none;">ADD TO BAG</a>
                </div>
            <% 
                    }
                } else { 
            %>
                <div style="grid-column: 1 / -1; text-align: center; padding: 5rem;">
                    <div style="font-size: 4rem; margin-bottom: 1rem;">🤍</div>
                    <p style="font-size: 1.2rem; color: var(--text-muted);">Your wishlist is empty. Start hearting your favorites!</p>
                    <a href="home" class="btn-primary" style="display: inline-block; margin-top: 2rem; text-decoration: none;">EXPLORE FASHION</a>
                </div>
            <% } %>
        </div>
    </main>

    <footer>
        <p>&copy; 2026 VogueHub Fashion Store. All rights reserved.</p>
    </footer>
</body>
</html>
