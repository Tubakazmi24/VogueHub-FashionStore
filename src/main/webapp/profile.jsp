<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.ecommerce.model.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile | VogueHub</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
    <style>
        .profile-wrapper {
            min-height: 80vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 3rem;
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
        @keyframes float {
            0% { transform: translate(0, 0) rotate(0deg); }
            100% { transform: translate(50px, 100px) rotate(360deg); }
        }

        .profile-card {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(15px);
            border: 1px solid rgba(255, 255, 255, 0.5);
            padding: 3rem;
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.08);
            width: 100%;
            max-width: 600px;
        }

        .profile-header {
            text-align: center;
            margin-bottom: 2.5rem;
        }

        .profile-avatar {
            width: 100px;
            height: 100px;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            border-radius: 50%;
            margin: 0 auto 1rem;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2.5rem;
            color: white;
            box-shadow: 0 10px 20px rgba(255, 63, 108, 0.2);
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1.5rem;
        }

        .form-group { margin-bottom: 1.5rem; }
        .form-group.full { grid-column: 1 / -1; }

        .form-group label {
            display: block;
            margin-bottom: 0.6rem;
            font-weight: 600;
            font-size: 0.9rem;
            color: var(--text-muted);
        }

        .form-group input, .form-group textarea {
            width: 100%;
            padding: 0.9rem 1.2rem;
            border-radius: 10px;
            border: 1px solid var(--border);
            background: white;
            font-family: inherit;
            transition: 0.3s;
        }

        .form-group input:focus {
            border-color: var(--primary);
            outline: none;
            box-shadow: 0 0 0 4px rgba(255, 63, 108, 0.05);
        }

        .alert-success {
            background: #f0fdf4;
            color: #16a34a;
            padding: 1rem;
            border-radius: 10px;
            margin-bottom: 2rem;
            text-align: center;
            font-weight: 500;
        }
    </style>
</head>
<body>
    <header>
        <div class="logo" onclick="location.href='home'">VogueHub</div>
        <nav class="main-nav">
            <ul>
                <li><a href="home" class="nav-link">HOME</a></li>
                <li><a href="my-orders" class="nav-link">MY ORDERS</a></li>
                <li><a href="cart" class="nav-link">CART</a></li>
            </ul>
        </nav>
    </header>

    <% 
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
    %>

    <main class="profile-wrapper">
        <div class="profile-card animate">
            <div class="profile-header">
                <div class="profile-avatar"><%= user.getName().charAt(0) %></div>
                <h1>My Account Details</h1>
                <p style="color: var(--text-muted);">Manage your personal information and preferences.</p>
            </div>

            <% if (request.getAttribute("success") != null) { %>
                <div class="alert-success"><%= request.getAttribute("success") %></div>
            <% } %>

            <form action="update-profile" method="POST">
                <div class="form-grid">
                    <div class="form-group full">
                        <label>Full Name</label>
                        <input type="text" name="name" value="<%= user.getName() %>" required>
                    </div>
                    <div class="form-group">
                        <label>Email Address (Read-only)</label>
                        <input type="email" value="<%= user.getEmail() %>" disabled style="background: #f9fafb; color: #9ca3af;">
                    </div>
                    <div class="form-group">
                        <label>Phone Number</label>
                        <input type="text" name="phone" value="<%= user.getPhone() != null ? user.getPhone() : "" %>" placeholder="Enter phone number">
                    </div>
                    <div class="form-group full">
                        <label>Default Shipping Address</label>
                        <textarea name="address" rows="3" placeholder="Enter your full address"><%= user.getAddress() != null ? user.getAddress() : "" %></textarea>
                    </div>
                </div>

                <button type="submit" class="btn-primary" style="width: 100%; padding: 1.2rem; border: none; font-size: 1rem; cursor: pointer; margin-top: 1rem;">
                    SAVE CHANGES
                </button>
            </form>
        </div>
    </main>

    <footer>
        <p>&copy; 2026 VogueHub Fashion Store. All rights reserved.</p>
    </footer>
</body>
</html>
