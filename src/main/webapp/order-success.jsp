<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Successful | VogueHub</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
    <style>
        .success-container {
            max-width: 600px;
            margin: 6rem auto;
            text-align: center;
            padding: 2rem;
        }

        .truck-icon {
            width: 120px;
            height: 120px;
            margin: 0 auto 2rem;
            color: #10b981;
            animation: drive 1.5s ease-out;
        }

        @keyframes drive {
            0% { transform: translateX(-100px); opacity: 0; }
            70% { transform: translateX(20px); opacity: 1; }
            100% { transform: translateX(0); }
        }

        .order-id {
            background: var(--bg-light);
            padding: 1rem 2rem;
            border-radius: 8px;
            display: inline-block;
            font-weight: 700;
            color: var(--text-dark);
            margin: 1.5rem 0;
            letter-spacing: 1px;
        }

        .success-message {
            font-size: 1.2rem;
            color: var(--text-muted);
            margin-bottom: 3rem;
        }
    </style>
</head>
<body>
    <header>
        <div class="logo" onclick="location.href='home'">VogueHub</div>
    </header>

    <main class="success-container animate">
        <div class="truck-icon">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <rect x="1" y="3" width="15" height="13"></rect>
                <polygon points="16 8 20 8 23 11 23 16 16 16 16 8"></polygon>
                <circle cx="5.5" cy="18.5" r="2.5"></circle>
                <circle cx="18.5" cy="18.5" r="2.5"></circle>
            </svg>
        </div>
        <h1>Order Placed Successfully!</h1>
        <p class="success-message">Thank you for shopping with VogueHub. Your stylish items will be arriving soon.</p>
        
        <div>Order Reference:</div>
        <div class="order-id">VH-<%= (int)(Math.random() * 1000000) %></div>

        <div style="margin-top: 2rem;">
            <a href="home" class="btn-primary" style="padding: 1rem 2rem; text-decoration: none; border-radius: 4px;">CONTINUE SHOPPING</a>
        </div>
    </main>

    <footer>
        <p>&copy; 2026 VogueHub Fashion Store. All rights reserved.</p>
    </footer>
</body>
</html>
