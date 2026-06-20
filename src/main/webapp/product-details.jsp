<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.ecommerce.model.*, java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Product Details | VogueHub</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
    <style>
        .details-container {
            max-width: 1200px;
            margin: 4rem auto;
            padding: 0 4%;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 4rem;
        }

        .product-image-large {
            width: 100%;
            border-radius: 12px;
            overflow: hidden;
            background: var(--bg-light);
        }

        .product-image-large img {
            width: 100%;
            height: auto;
            display: block;
        }

        .product-info h1 {
            font-size: 2.5rem;
            color: var(--text-dark);
            margin-bottom: 0.5rem;
        }

        .category-tag {
            color: var(--primary);
            text-transform: uppercase;
            font-weight: 700;
            font-size: 0.9rem;
            margin-bottom: 1.5rem;
            display: block;
        }

        .price-large {
            font-size: 2rem;
            font-weight: 700;
            color: var(--text-dark);
            margin-bottom: 2rem;
        }

        .selector-label {
            font-weight: 700;
            font-size: 0.9rem;
            margin-bottom: 1rem;
            display: block;
            text-transform: uppercase;
        }

        .size-buttons {
            display: flex;
            gap: 10px;
            margin-bottom: 2rem;
        }

        .size-btn {
            width: 45px;
            height: 45px;
            border: 1px solid var(--border);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            font-weight: 600;
            transition: 0.3s;
        }

        .size-btn:hover, .size-btn.active {
            border-color: var(--primary);
            color: var(--primary);
        }

        .color-dots {
            display: flex;
            gap: 15px;
            margin-bottom: 2.5rem;
        }

        .color-dot {
            width: 25px;
            height: 25px;
            border-radius: 50%;
            cursor: pointer;
            border: 2px solid transparent;
            transition: 0.3s;
        }

        .color-dot:hover { transform: scale(1.2); }
        .color-dot.active { border-color: var(--text-dark); }

        .description-box {
            color: var(--text-muted);
            line-height: 1.8;
            margin-bottom: 3rem;
            font-size: 1.1rem;
        }

        /* Related Products */
        .related-section {
            max-width: 1200px;
            margin: 6rem auto;
            padding: 0 4%;
        }

        .related-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
            gap: 2rem;
            margin-top: 2rem;
        }
    </style>
</head>
<body>
    <header>
        <div class="logo" onclick="location.href='home'">VogueHub</div>
        <nav class="main-nav">
            <ul>
                <li><a href="home" class="nav-link">HOME</a></li>
                <li><a href="home?categoryId=2" class="nav-link">MEN</a></li>
                <li><a href="home?categoryId=1" class="nav-link">WOMEN</a></li>
                <li><a href="home?categoryId=3" class="nav-link">BEAUTY</a></li>
                <li><a href="home?categoryId=4" class="nav-link">GENZ</a></li>
            </ul>
        </nav>
    </header>

    <% 
        Product product = (Product) request.getAttribute("product");
        List<Product> relatedProducts = (List<Product>) request.getAttribute("relatedProducts");
        
        if (product != null) {
            String imgPath = product.getImageUrl();
            if (imgPath != null && !imgPath.startsWith("http")) {
                imgPath = request.getContextPath() + "/" + imgPath;
            }
    %>
    <main class="details-container animate">
        <div class="product-image-large">
            <img src="<%= imgPath %>" alt="<%= product.getName() %>">
        </div>
        
        <div class="product-info">
            <span class="category-tag"><%= product.getCategoryName() %></span>
            <h1><%= product.getName() %></h1>
            <div class="price-large">$<%= String.format("%.2f", product.getPrice()) %></div>
            
            <span class="selector-label">Select Size</span>
            <div class="size-buttons">
                <div class="size-btn">S</div>
                <div class="size-btn active">M</div>
                <div class="size-btn">L</div>
                <div class="size-btn">XL</div>
            </div>

            <span class="selector-label">Select Color</span>
            <div class="color-dots">
                <div class="color-dot active" style="background: #282c3f;"></div>
                <div class="color-dot" style="background: #ff3f6c;"></div>
                <div class="color-dot" style="background: #eaeaec;"></div>
            </div>

            <div class="description-box">
                <%= product.getDescription() %>
            </div>

            <div style="display: flex; gap: 1rem; align-items: center;">
                <a href="add-to-cart?id=<%= product.getId() %>" class="btn-primary" style="padding: 1.2rem 3rem; font-size: 1.1rem; display: inline-block; border-radius: 4px; text-decoration: none; flex-grow: 1; text-align: center;">
                    ADD TO BAG
                </a>
                <% 
                    List<Product> detailsWishlist = (List<Product>) session.getAttribute("wishlist");
                    boolean isInWish = false;
                    if (detailsWishlist != null) {
                        for (Product wp : detailsWishlist) {
                            if (wp.getId() == product.getId()) {
                                isInWish = true;
                                break;
                            }
                        }
                    }
                %>
                <a href="add-to-wishlist?id=<%= product.getId() %>" class="wish-icon-details <%= isInWish ? "active" : "" %>" 
                   style="width: 55px; height: 55px; border-radius: 4px; border: 1px solid var(--border); display: flex; align-items: center; justify-content: center; text-decoration: none; transition: 0.3s; background: <%= isInWish ? "#fff1f2" : "white" %>;">
                    <svg viewBox="0 0 24 24" width="24" height="24" stroke="currentColor" stroke-width="2" fill="<%= isInWish ? "var(--primary)" : "none" %>" style="color: <%= isInWish ? "var(--primary)" : "#282c3f" %>;">
                        <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l8.78-8.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
                    </svg>
                </a>
            </div>
        </div>
    </main>

    <% if (relatedProducts != null && !relatedProducts.isEmpty()) { %>
    <section class="related-section">
        <h2 style="font-size: 1.5rem; border-bottom: 1px solid var(--border); padding-bottom: 1rem;">You Might Also Like</h2>
        <div class="related-grid">
            <% for (Product rel : relatedProducts) { 
                String relImg = rel.getImageUrl();
                if (relImg != null && !relImg.startsWith("http")) {
                    relImg = request.getContextPath() + "/" + relImg;
                }
            %>
                <div class="feature-card animate" onclick="location.href='product-details?id=<%= rel.getId() %>'">
                    <img src="<%= relImg %>" alt="<%= rel.getName() %>" style="height: 250px;">
                    <h3><%= rel.getName() %></h3>
                    <p class="price-tag">$<%= String.format("%.2f", rel.getPrice()) %></p>
                </div>
            <% } %>
        </div>
    </section>
    <% } %>

    <% } %>

    <footer>
        <p>&copy; 2026 VogueHub Fashion Store. All rights reserved.</p>
    </footer>

    <script>
        // Size Selection Logic
        const sizeBtns = document.querySelectorAll('.size-btn');
        sizeBtns.forEach(btn => {
            btn.addEventListener('click', () => {
                sizeBtns.forEach(b => b.classList.remove('active'));
                btn.classList.add('active');
            });
        });

        // Color Selection Logic
        const colorDots = document.querySelectorAll('.color-dot');
        colorDots.forEach(dot => {
            dot.addEventListener('click', () => {
                colorDots.forEach(d => d.classList.remove('active'));
                dot.classList.add('active');
            });
        });
    </script>
</body>
</html>
