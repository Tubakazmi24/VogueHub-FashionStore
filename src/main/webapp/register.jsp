<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.ecommerce.model.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>VogueHub | Create Account</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
    <style>
        .register-container {
            max-width: 500px;
            margin: 50px auto;
            padding: 2.5rem;
            background: white;
            border-radius: 16px;
            border: 1px solid var(--border);
            box-shadow: 0 15px 35px rgba(0,0,0,0.08);
        }
        .form-group {
            margin-bottom: 1.5rem;
        }
        .form-group label {
            display: block;
            margin-bottom: 0.6rem;
            font-weight: 600;
            font-size: 0.9rem;
            color: var(--text-dark);
        }
        .form-group input, .form-group textarea {
            width: 100%;
            padding: 0.9rem 1.2rem;
            border-radius: 8px;
            border: 1px solid var(--border);
            font-family: inherit;
            transition: 0.3s;
            background: white;
            color: var(--text-dark);
        }
        .form-group input:focus, .form-group textarea:focus {
            border-color: var(--primary);
            outline: none;
            box-shadow: 0 0 0 4px rgba(255, 63, 108, 0.1);
        }
        .alert {
            padding: 1rem;
            border-radius: 8px;
            margin-bottom: 1.5rem;
            text-align: center;
        }
        .alert-error { background: #fff1f2; color: #e11d48; }
        .alert-success { background: #f0fdf4; color: #16a34a; }
    </style>
</head>
<body>
    <header>
        <div class="logo" onclick="location.href='home'" style="cursor: pointer;">VogueHub</div>
        <nav class="main-nav">
            <ul>
                <li><a href="home" class="nav-link">HOME</a></li>
                <li><a href="login.jsp" class="nav-link">LOGIN</a></li>
                <% 
                    int cartCount = 0;
                    List<com.ecommerce.model.CartItem> cartItems = (List<com.ecommerce.model.CartItem>) session.getAttribute("cart");
                    if (cartItems != null) {
                        for (com.ecommerce.model.CartItem item : cartItems) {
                            cartCount += item.getQuantity();
                        }
                    }
                %>
                <li><a href="cart" class="btn-primary" style="padding: 0.5rem 1rem; text-decoration: none; border-radius: 8px;">Cart 🛒 (<%= cartCount %>)</a></li>
            </ul>
        </nav>
    </header>

    <div class="register-container animate">
        <h2 style="margin-bottom: 1.5rem; text-align: center;">Join VogueHub</h2>
        
        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-error"><%= request.getAttribute("error") %></div>
        <% } %>
        
        <% if (request.getAttribute("success") != null) { %>
            <div class="alert alert-success"><%= request.getAttribute("success") %></div>
        <% } %>

        <form action="register" method="POST">
            <div class="form-group">
                <label for="name">Full Name</label>
                <input type="text" id="name" name="name" required>
            </div>
            <div class="form-group">
                <label for="email">Email Address</label>
                <input type="email" id="email" name="email" required>
            </div>
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" required>
            </div>
            <div class="form-group">
                <label for="phone">Phone Number</label>
                <input type="tel" id="phone" name="phone">
            </div>
            <div class="form-group">
                <label for="address">Address</label>
                <textarea id="address" name="address" rows="3"></textarea>
            </div>
            <button type="submit" class="btn btn-primary" style="width: 100%;">Create Account</button>
        </form>
        <p style="margin-top: 1.5rem; text-align: center; color: var(--text-muted);">
            Already have an account? <a href="login.jsp" style="color: var(--primary-color);">Login here</a>
        </p>
    </div>

    <footer>
        <p>&copy; 2026 NexStore. All rights reserved.</p>
    </footer>

    <script src="js/main.js"></script>
</body>
</html>
