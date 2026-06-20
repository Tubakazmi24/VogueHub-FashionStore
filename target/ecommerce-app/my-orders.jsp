<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.ecommerce.model.*, java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Orders | VogueHub</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
    <style>
        .orders-container {
            max-width: 1000px;
            margin: 4rem auto;
            padding: 0 4%;
        }

        .order-card {
            background: white;
            border-radius: 16px;
            overflow: hidden;
            margin-bottom: 2.5rem;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            border: 1px solid var(--border);
        }

        .order-header {
            background: #fcfcfd;
            padding: 1.5rem 2rem;
            border-bottom: 1px solid var(--border);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .order-meta h3 { font-size: 1.1rem; color: var(--text-dark); margin-bottom: 0.3rem; }
        .order-meta p { color: var(--text-muted); font-size: 0.85rem; }

        .order-body {
            padding: 2rem;
        }

        .delivery-status {
            display: flex;
            align-items: center;
            gap: 1rem;
            margin-bottom: 2rem;
            color: #16a34a;
            font-weight: 700;
            font-size: 0.95rem;
        }

        .item-list {
            display: flex;
            flex-direction: column;
            gap: 1.5rem;
        }

        .item-row {
            display: flex;
            align-items: center;
            gap: 1.5rem;
        }

        .item-img {
            width: 80px;
            height: 100px;
            object-fit: cover;
            border-radius: 8px;
            background: var(--bg);
        }

        .item-info h4 { font-size: 1rem; margin-bottom: 0.3rem; }
        .item-info p { color: var(--text-muted); font-size: 0.85rem; }

        .order-footer {
            padding: 1.5rem 2rem;
            background: #fcfcfd;
            border-top: 1px solid var(--border);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .total-price { font-size: 1.2rem; font-weight: 800; color: var(--primary); }

        /* Custom Modal Styles */
        .modal-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.4);
            backdrop-filter: blur(8px);
            display: none;
            align-items: center;
            justify-content: center;
            z-index: 1000;
            animation: fadeIn 0.3s ease;
        }

        .modal-content {
            background: white;
            padding: 2.5rem;
            border-radius: 20px;
            max-width: 400px;
            width: 90%;
            text-align: center;
            box-shadow: 0 20px 50px rgba(0,0,0,0.2);
            animation: slideUp 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        }

        .modal-content h2 { margin-bottom: 1rem; color: var(--text-dark); }
        .modal-content p { color: var(--text-muted); margin-bottom: 2rem; line-height: 1.5; }

        .modal-actions {
            display: flex;
            gap: 1rem;
            justify-content: center;
        }

        .btn-confirm-cancel {
            background: #ff3f6c;
            color: white;
            border: none;
            padding: 0.8rem 1.5rem;
            border-radius: 8px;
            font-weight: 700;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn-keep-order {
            background: var(--text-dark);
            color: white;
            border: none;
            padding: 0.8rem 1.5rem;
            border-radius: 8px;
            font-weight: 700;
            cursor: pointer;
            transition: 0.3s;
        }

        @keyframes slideUp {
            from { transform: translateY(30px); opacity: 0; }
            to { transform: translateY(0); opacity: 1; }
        }
    </style>
</head>
<body>
    <header>
        <div class="logo" onclick="location.href='home'">VogueHub</div>
        <nav class="main-nav">
            <ul>
                <li><a href="home" class="nav-link">HOME</a></li>
                <li><a href="wishlist.jsp" class="nav-link">WISHLIST</a></li>
                <li><a href="cart" class="nav-link">CART</a></li>
            </ul>
        </nav>
    </header>

    <main class="orders-container animate">
        <h1 style="margin-bottom: 2rem;">My Order History</h1>

        <% 
            List<Order> orders = (List<Order>) request.getAttribute("orders");
            com.ecommerce.dao.OrderDAO orderDAO = new com.ecommerce.dao.OrderDAO();
            
            if (orders != null && !orders.isEmpty()) {
                for (Order o : orders) {
                    List<OrderItem> items = orderDAO.getOrderItemsByOrderId(o.getId());
        %>
            <div class="order-card">
                <div class="order-header">
                    <div class="order-meta">
                        <h3>Order #VH-<%= 1000 + o.getId() %></h3>
                        <p>Placed on: <%= o.getOrderDate() %></p>
                    </div>
                    <div class="total-price">$<%= String.format("%.2f", o.getTotalAmount()) %></div>
                </div>
                
                <div class="order-body">
                    <div class="delivery-status" style="color: <%= "Cancelled".equals(o.getStatus()) ? "#696b79" : "#16a34a" %>;">
                        <% if ("Cancelled".equals(o.getStatus())) { %>
                            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                <circle cx="12" cy="12" r="10"></circle>
                                <line x1="15" y1="9" x2="9" y2="15"></line>
                                <line x1="9" y1="9" x2="15" y2="15"></line>
                            </svg>
                            Order Cancelled
                        <% } else { %>
                            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                <rect x="1" y="3" width="15" height="13"></rect>
                                <polygon points="16 8 20 8 23 11 23 16 16 16 16 8"></polygon>
                                <circle cx="5.5" cy="18.5" r="2.5"></circle>
                                <circle cx="18.5" cy="18.5" r="2.5"></circle>
                            </svg>
                            <%= o.getStatus() %> - Arriving Soon
                        <% } %>
                    </div>

                    <div class="item-list">
                        <% for (OrderItem item : items) { 
                            String img = item.getProductImage();
                            if (img != null && !img.startsWith("http")) {
                                img = request.getContextPath() + "/" + img;
                            }
                        %>
                            <div class="item-row">
                                <img src="<%= img %>" alt="<%= item.getProductName() %>" class="item-img">
                                <div class="item-info">
                                    <h4><%= item.getProductName() %></h4>
                                    <p>Qty: <%= item.getQuantity() %> | Price: $<%= String.format("%.2f", item.getPrice()) %></p>
                                </div>
                            </div>
                        <% } %>
                    </div>
                </div>
                
                <div class="order-footer">
                    <p style="font-size: 0.9rem; color: var(--text-muted);">
                        <strong>Shipping to:</strong> <%= o.getShippingAddress() %>
                    </p>
                    <div style="display: flex; gap: 1rem;">
                        <% if ("Confirmed".equals(o.getStatus())) { %>
                            <button class="btn-cancel" 
                               style="padding: 0.6rem 1.2rem; font-size: 0.8rem; border: 1px solid #eaeaec; border-radius: 4px; background: none; color: #696b79; cursor: pointer; font-weight: 700; transition: 0.3s;"
                               onclick="showCancelModal(<%= o.getId() %>)">CANCEL ORDER</button>
                        <% } %>
                        <button class="btn-primary" style="padding: 0.6rem 1.2rem; font-size: 0.8rem;" onclick="location.href='home'">BUY AGAIN</button>
                    </div>
                </div>
            </div>
        <% 
                }
            } else { 
        %>
            <div style="text-align: center; padding: 5rem;">
                <div style="font-size: 4rem; margin-bottom: 1.5rem;">📦</div>
                <p style="font-size: 1.2rem; color: var(--text-muted);">You haven't placed any orders yet.</p>
                <a href="home" class="btn-primary" style="display: inline-block; margin-top: 2rem; text-decoration: none;">START SHOPPING</a>
            </div>
        <% } %>
    </main>

    <footer>
        <p>&copy; 2026 VogueHub Fashion Store. All rights reserved.</p>
    </footer>
    <!-- Custom Modal HTML -->
    <div id="cancelModal" class="modal-overlay">
        <div class="modal-content">
            <h2>Cancel Order?</h2>
            <p>Are you sure you want to cancel this order? This action cannot be undone.</p>
            <div class="modal-actions">
                <button class="btn-keep-order" onclick="hideModal()">NO, KEEP IT</button>
                <button id="confirmCancelBtn" class="btn-confirm-cancel">YES, CANCEL</button>
            </div>
        </div>
    </div>

    <script>
        let currentOrderId = null;

        function showCancelModal(orderId) {
            currentOrderId = orderId;
            document.getElementById('cancelModal').style.display = 'flex';
            document.getElementById('confirmCancelBtn').onclick = function() {
                location.href = 'cancel-order?id=' + currentOrderId;
            };
        }

        function hideModal() {
            document.getElementById('cancelModal').style.display = 'none';
        }

        // Close modal if clicking outside
        window.onclick = function(event) {
            let modal = document.getElementById('cancelModal');
            if (event.target == modal) {
                hideModal();
            }
        }
    </script>
</body>
</html>
