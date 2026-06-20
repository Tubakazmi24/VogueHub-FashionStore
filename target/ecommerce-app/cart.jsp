<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.ecommerce.model.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Your Cart | VogueHub</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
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

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Outfit', sans-serif;
            background: var(--bg);
            color: var(--text-dark);
            min-height: 100vh;
            padding: 2rem;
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

        /* Custom Scrollbar */
        ::-webkit-scrollbar { width: 8px; }
        ::-webkit-scrollbar-track { background: var(--bg); }
        ::-webkit-scrollbar-thumb { 
            background: var(--primary); 
            border-radius: 10px;
        }

        .container {
            max-width: 1000px;
            margin: 0 auto;
            position: relative;
        }

        /* Shipping Progress Bar */
        .shipping-tracker {
            background: var(--white);
            padding: 1.5rem;
            border-radius: 12px;
            margin-bottom: 2rem;
            border: 1px solid var(--border);
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
        }

        .progress-container {
            height: 8px;
            background: #eee;
            border-radius: 10px;
            margin: 10px 0;
            overflow: hidden;
        }

        .progress-bar {
            height: 100%;
            background: linear-gradient(90deg, var(--primary), #ff8da1);
            transition: width 1s ease-in-out;
        }

        .cart-card {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.5);
            border-radius: 16px;
            padding: 2.5rem;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
            animation: slideUp 0.6s ease-out;
        }

        .cart-item {
            display: grid;
            grid-template-columns: 100px 1fr auto auto;
            align-items: center;
            gap: 2rem;
            padding: 1.5rem 0;
            border-bottom: 1px solid var(--border);
            transition: 0.4s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .cart-item:hover {
            transform: scale(1.01) translateX(10px);
            background: rgba(255, 63, 108, 0.02);
            border-radius: 8px;
        }

        .item-img {
            width: 85px;
            height: 85px;
            border-radius: 12px;
            object-fit: cover;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        .btn-back {
            color: var(--text-muted);
            text-decoration: none !important;
            display: flex;
            align-items: center;
            gap: 0.5rem;
            transition: 0.3s;
            font-weight: 600;
        }

        .btn-back:hover { 
            color: var(--primary);
        }

        .btn-checkout {
            background: var(--primary);
            color: white;
            text-decoration: none !important;
            padding: 1rem 2.5rem;
            border-radius: 12px;
            font-weight: 600;
            transition: 0.4s;
            box-shadow: 0 10px 20px rgba(255, 63, 108, 0.2);
            display: inline-block;
        }

        .btn-checkout:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 30px rgba(255, 63, 108, 0.3);
            background: var(--secondary);
            color: white;
        }

        .cart-header h1 {
            font-size: 1.8rem;
            font-weight: 800;
        }

        .cart-summary {
            margin-top: 2rem;
            display: flex;
            flex-direction: column;
            align-items: flex-end;
            gap: 1.5rem;
        }

        .total { font-size: 1.5rem; font-weight: 700; }
        .total span { color: var(--primary); }

        .cart-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
        }

        .empty-cart {
            text-align: center;
            padding: 4rem 0;
        }

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.02); }
            100% { transform: scale(1); }
        }

        .pulse-text {
            animation: pulse 2s infinite ease-in-out;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="cart-header">
            <a href="home" class="btn-back">← Back to Shopping</a>
            <h1>Your Shopping Bag</h1>
        </div>

        <% 
            List<CartItem> cartList = (List<CartItem>) session.getAttribute("cart");
            double currentTotal = 0;
            if (cartList != null) {
                for (CartItem item : cartList) currentTotal += item.getSubtotal();
            }
            double freeShippingThreshold = 1000.00;
            double progress = Math.min((currentTotal / freeShippingThreshold) * 100, 100);
            double remaining = freeShippingThreshold - currentTotal;
        %>

        <div class="shipping-tracker animate">
            <div style="display: flex; justify-content: space-between; font-weight: 600; font-size: 0.9rem;">
                <% if (currentTotal >= freeShippingThreshold) { %>
                    <span style="color: #10b981;">🎉 You've unlocked FREE SHIPPING!</span>
                <% } else { %>
                    <span>Add <span style="color: var(--primary);">$<%= String.format("%.2f", remaining) %></span> more for FREE SHIPPING</span>
                <% } %>
                <span>$<%= (int)freeShippingThreshold %></span>
            </div>
            <div class="progress-container">
                <div class="progress-bar" style="width: <%= progress %>%"></div>
            </div>
        </div>

        <div class="cart-card">
            <% 
                List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
                double total = 0;
                if (cart != null && !cart.isEmpty()) {
                    for (CartItem item : cart) {
                        total += item.getSubtotal();
                        String imgPath = item.getProduct().getImageUrl();
                        if (!imgPath.startsWith("http")) {
                            imgPath = request.getContextPath() + "/" + imgPath;
                        }
            %>
                <div class="cart-item">
                    <img src="<%= imgPath %>" class="item-img" alt="<%= item.getProduct().getName() %>">
                    <div class="item-info">
                        <h3><%= item.getProduct().getName() %></h3>
                        <p><%= item.getProduct().getCategoryName() %></p>
                    </div>
                    <div class="quantity-controls" style="display: flex; align-items: center; gap: 1rem;">
                        <a href="update-cart?id=<%= item.getProduct().getId() %>&action=decrease" 
                           style="background: var(--bg); color: var(--text-dark); text-decoration: none; width: 32px; height: 32px; display: flex; align-items: center; justify-content: center; border-radius: 50%; border: 1px solid var(--border); font-weight: 700; transition: 0.3s;">-</a>
                        
                        <div class="quantity" style="min-width: 40px; text-align: center; font-weight: 700;">x <%= item.getQuantity() %></div>
                        
                        <a href="update-cart?id=<%= item.getProduct().getId() %>&action=increase" 
                           style="background: var(--bg); color: var(--text-dark); text-decoration: none; width: 32px; height: 32px; display: flex; align-items: center; justify-content: center; border-radius: 50%; border: 1px solid var(--border); font-weight: 700; transition: 0.3s;">+</a>
                    </div>
                    <div class="price">$<%= String.format("%.2f", item.getSubtotal()) %></div>
                    <a href="update-cart?id=<%= item.getProduct().getId() %>&action=remove" style="color: #ef4444; text-decoration: none; font-size: 0.8rem; margin-left: 1rem;">Remove</a>
                </div>
            <% 
                    }
            %>
                <div class="cart-summary">
                    <div class="total">Grand Total: <span>$<%= String.format("%.2f", total) %></span></div>
                    <a href="checkout" class="btn-checkout">Proceed to Checkout</a>
                </div>
            <% 
                } else { 
            %>
                <div class="empty-cart">
                    <div style="font-size: 4rem; margin-bottom: 1.5rem;">🛍️</div>
                    <p class="pulse-text" style="color: var(--text-muted); font-size: 1.2rem; margin-bottom: 2rem;">Your cart is feeling a bit light...</p>
                    <a href="home" class="btn-checkout">Browse Products</a>
                </div>
            <% } %>
        </div>
    </div>
</body>
</html>
