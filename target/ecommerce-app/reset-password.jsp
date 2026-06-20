<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Set New Password | VogueHub</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
    <style>
        .reset-wrapper {
            min-height: 80vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2rem;
        }

        .reset-card {
            background: white;
            padding: 3rem;
            border-radius: 16px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.08);
            width: 100%;
            max-width: 450px;
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.6rem;
            font-weight: 600;
        }

        .form-group input {
            width: 100%;
            padding: 0.9rem 1.2rem;
            border-radius: 8px;
            border: 1px solid var(--border);
            font-family: inherit;
        }
    </style>
</head>
<body>
    <header>
        <div class="logo" onclick="location.href='home'">VogueHub</div>
    </header>

    <main class="reset-wrapper">
        <div class="reset-card animate">
            <h1 style="margin-bottom: 0.5rem; text-align: center;">New Password</h1>
            <p style="color: var(--text-muted); margin-bottom: 2rem; text-align: center;">Set a strong password to secure your account.</p>

            <% String email = (String) session.getAttribute("resetEmail"); %>
            <p style="background: var(--bg-light); padding: 0.8rem; border-radius: 8px; font-size: 0.9rem; margin-bottom: 2rem; text-align: center; color: var(--text-dark);">
                Resetting for: <strong><%= email %></strong>
            </p>

            <form action="reset-password" method="POST">
                <div class="form-group">
                    <label>New Password</label>
                    <input type="password" name="password" required placeholder="Min 6 characters">
                </div>
                <div class="form-group">
                    <label>Confirm Password</label>
                    <input type="password" name="confirmPassword" required placeholder="Repeat password">
                </div>

                <button type="submit" class="btn-primary" style="width: 100%; padding: 1rem; border: none; font-size: 1rem; cursor: pointer;">
                    UPDATE PASSWORD
                </button>
            </form>
        </div>
    </main>

    <footer>
        <p>&copy; 2026 VogueHub Fashion Store. All rights reserved.</p>
    </footer>
</body>
</html>
