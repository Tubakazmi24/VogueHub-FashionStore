<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.ecommerce.model.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | VogueHub</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
    <style>
        .login-wrapper {
            min-height: 80vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2rem;
        }

        .login-card {
            background: white;
            padding: 3rem;
            border-radius: 16px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.08);
            width: 100%;
            max-width: 450px;
            border: 1px solid var(--border);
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

        .form-group input {
            width: 100%;
            padding: 0.9rem 1.2rem;
            border-radius: 8px;
            border: 1px solid var(--border);
            font-family: inherit;
            transition: 0.3s;
        }

        .form-group input:focus {
            border-color: var(--primary);
            outline: none;
            box-shadow: 0 0 0 4px rgba(255, 63, 108, 0.1);
        }

        .forgot-link {
            display: block;
            text-align: right;
            font-size: 0.85rem;
            color: var(--primary);
            text-decoration: none;
            margin-top: -1rem;
            margin-bottom: 1.5rem;
            font-weight: 600;
        }

        .error-alert {
            background: #fff1f2;
            color: #e11d48;
            padding: 1rem;
            border-radius: 8px;
            margin-bottom: 1.5rem;
            font-size: 0.9rem;
            text-align: center;
            font-weight: 500;
        }
    </style>
</head>
<body>
    <header>
        <div class="logo" onclick="location.href='home'">VogueHub</div>
    </header>

    <main class="login-wrapper">
        <div class="login-card animate">
            <h1 style="text-align: center; margin-bottom: 0.5rem;">Welcome Back</h1>
            <p style="text-align: center; color: var(--text-muted); margin-bottom: 2rem;">Please enter your details to sign in.</p>
            
            <% if (request.getAttribute("error") != null) { %>
                <div class="error-alert"><%= request.getAttribute("error") %></div>
            <% } %>

            <% if (request.getAttribute("success") != null) { %>
                <div style="background: #f0fdf4; color: #16a34a; padding: 1rem; border-radius: 8px; margin-bottom: 1.5rem; text-align: center; font-size: 0.9rem; font-weight: 500;">
                    <%= request.getAttribute("success") %>
                </div>
            <% } %>

            <form action="login" method="POST">
                <div class="form-group">
                    <label>Email Address</label>
                    <input type="email" name="email" required placeholder="name@example.com">
                </div>
                <div class="form-group">
                    <label>Password</label>
                    <input type="password" name="password" required placeholder="••••••••">
                </div>
                
                <a href="forgot-password.jsp" class="forgot-link">Forgot Password?</a>

                <button type="submit" class="btn-primary" style="width: 100%; padding: 1rem; border: none; font-size: 1rem; cursor: pointer;">
                    SIGN IN
                </button>
            </form>

            <p style="text-align: center; margin-top: 2rem; font-size: 0.95rem; color: var(--text-muted);">
                New to VogueHub? <a href="register.jsp" style="color: var(--primary); font-weight: 600; text-decoration: none;">Join now</a>
            </p>
        </div>
    </main>

    <footer>
        <p>&copy; 2026 VogueHub Fashion Store. All rights reserved.</p>
    </footer>
</body>
</html>
