<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Forgot Password | VogueHub</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
    <style>
        .recovery-wrapper {
            min-height: 80vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2rem;
        }

        .recovery-card {
            background: white;
            padding: 3rem;
            border-radius: 16px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.08);
            width: 100%;
            max-width: 450px;
            text-align: center;
        }

        .form-group {
            text-align: left;
            margin-bottom: 2rem;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.6rem;
            font-weight: 600;
            font-size: 0.9rem;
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

    <main class="recovery-wrapper">
        <div class="recovery-card animate">
            <div style="font-size: 3rem; margin-bottom: 1.5rem;">🔐</div>
            <h1>Reset Password</h1>
            <p style="color: var(--text-muted); margin-bottom: 2rem;">Enter your email address and we'll help you get back into your account.</p>

            <form action="forgot-password" method="POST">
                <div class="form-group">
                    <label>Email Address</label>
                    <input type="email" name="email" required placeholder="name@example.com">
                </div>

                <button type="submit" class="btn-primary" style="width: 100%; padding: 1rem; border: none; font-size: 1rem; cursor: pointer;">
                    VERIFY EMAIL
                </button>
            </form>

            <div style="margin-top: 2rem;">
                <a href="login.jsp" style="color: var(--text-muted); text-decoration: none; font-size: 0.9rem;">← Back to Login</a>
            </div>
        </div>
    </main>

    <footer>
        <p>&copy; 2026 VogueHub Fashion Store. All rights reserved.</p>
    </footer>
</body>
</html>
