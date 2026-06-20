<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.ecommerce.model.*, java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Checkout | VogueHub</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
    <style>
        .checkout-container {
            max-width: 1100px;
            margin: 4rem auto;
            padding: 0 4%;
            display: grid;
            grid-template-columns: 1.5fr 1fr;
            gap: 3rem;
        }

        .checkout-form {
            background: var(--white);
            padding: 2rem;
            border-radius: 12px;
            border: 1px solid var(--border);
        }

        .order-summary {
            background: var(--bg-light);
            padding: 2rem;
            border-radius: 12px;
            height: fit-content;
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-group label {
            display: block;
            font-weight: 600;
            margin-bottom: 0.5rem;
            font-size: 0.9rem;
        }

        .form-group input {
            width: 100%;
            padding: 12px;
            border: 1px solid var(--border);
            border-radius: 6px;
            font-family: inherit;
        }

        .summary-item {
            display: flex;
            justify-content: space-between;
            margin-bottom: 1rem;
            font-size: 0.95rem;
        }

        .total-row {
            border-top: 2px solid var(--border);
            margin-top: 1rem;
            padding-top: 1rem;
            font-weight: 800;
            font-size: 1.2rem;
        }
    </style>
</head>
<body>
    <header>
        <div class="logo" onclick="location.href='home'">VogueHub</div>
        <div style="font-weight: 700; color: var(--text-muted);">SECURE CHECKOUT</div>
    </header>

    <main class="checkout-container animate">
        <div class="checkout-form">
            <h2 style="margin-bottom: 2rem;">Shipping Address</h2>
            <form action="checkout" method="post">
                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" name="name" required placeholder="Enter your full name">
                </div>
                <div class="form-group">
                    <label>Detailed Address</label>
                    <input type="text" name="address" required placeholder="House No, Street, Locality">
                </div>
                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1rem;">
                    <div class="form-group">
                        <label>City</label>
                        <input type="text" name="city" required placeholder="City">
                    </div>
                    <div class="form-group">
                        <label>Pincode / Zip</label>
                        <input type="text" name="zip" required placeholder="6-digit code">
                    </div>
                </div>
                
                <h2 style="margin: 2rem 0 1.5rem;">Payment Method</h2>
                <div style="padding: 1rem; border: 1px solid var(--primary); border-radius: 8px; background: #fff5f7; display: flex; align-items: center; gap: 10px;">
                    <input type="radio" checked>
                    <span style="font-weight: 600;">Cash on Delivery (COD)</span>
                </div>

                <button type="submit" class="btn-primary" style="width: 100%; margin-top: 2rem; padding: 1.2rem; font-size: 1.1rem; border: none; cursor: pointer;">
                    PLACE ORDER
                </button>
            </form>
        </div>

        <div class="order-summary">
            <h2 style="margin-bottom: 1.5rem;">Order Summary</h2>
            <% 
                List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
                double subtotal = 0;
                if (cart != null) {
                    for (CartItem item : cart) {
                        subtotal += item.getSubtotal();
            %>
                <div class="summary-item">
                    <span><%= item.getProduct().getName() %> (x<%= item.getQuantity() %>)</span>
                    <span>$<%= String.format("%.2f", item.getSubtotal()) %></span>
                </div>
            <% 
                    }
                }
                double shipping = 5.00;
                double total = subtotal + shipping;
            %>
            <div class="summary-item" style="color: var(--text-muted);">
                <span>Subtotal</span>
                <span>$<%= String.format("%.2f", subtotal) %></span>
            </div>
            <div class="summary-item" style="color: var(--text-muted);">
                <span>Shipping</span>
                <span>$<%= String.format("%.2f", shipping) %></span>
            </div>
            <div class="summary-item total-row">
                <span>Total Amount</span>
                <span>$<%= String.format("%.2f", total) %></span>
            </div>
            
            <p style="font-size: 0.8rem; color: var(--text-muted); margin-top: 2rem; text-align: center;">
                🔒 Secure transaction. Your data is encrypted.
            </p>
        </div>
    </main>

    <footer>
        <p>&copy; 2026 VogueHub Fashion Store. All rights reserved.</p>
    </footer>
</body>
</html>
