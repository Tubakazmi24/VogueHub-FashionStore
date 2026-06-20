<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.ecommerce.model.*" %>
<%
    // Ensure the request goes through HomeServlet to load products
    if (request.getAttribute("productList") == null) {
        response.sendRedirect("home");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>VogueHub | Premium Fashion Store</title>
    <meta name="description" content="Discover the future of shopping with NexStore. Premium products, seamless experience.">
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="css/style.css?v=3">
</head>
<body>
    <header>
        <div class="logo">VogueHub</div>
        
        <nav class="main-nav">
            <ul>
                <li><a href="home" class="nav-link">HOME</a></li>
                <li><a href="home?categoryId=2" class="nav-link">MEN</a></li>
                <li><a href="home?categoryId=1" class="nav-link">WOMEN</a></li>
                <li><a href="home?categoryId=3" class="nav-link">ACCESSORIES</a></li>
                <li><a href="home?categoryId=4" class="nav-link">GENZ</a></li>

                <li style="margin-left: 1rem; margin-right: 1rem;">
                    <form action="home" method="get" class="search-box" style="margin: 0; max-width: 300px;">
                        <span class="search-icon">🔍</span>
                        <input type="text" name="search" placeholder="Search..." value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>" style="padding: 8px 10px 8px 35px;">
                    </form>
                </li>
                <li><a href="wishlist.jsp" class="nav-link">❤️ WISHLIST</a></li>

                <% 
                    User user = (User) session.getAttribute("user");
                    if (user != null) {
                %>
                    <li><a href="profile.jsp" class="nav-link">👤 <%= user.getName().split(" ")[0] %></a></li>
                    <li><a href="my-orders" class="nav-link">MY ORDERS</a></li>
                    <li><a href="logout" class="nav-link">LOGOUT</a></li>
                <% } else { %>
                    <li><a href="login.jsp" class="nav-link">LOGIN</a></li>
                    <li><a href="register.jsp" class="nav-link">REGISTER</a></li>
                <% } %>

                <% 
                    int cartCount = 0;
                    List<CartItem> cartItems = (List<CartItem>) session.getAttribute("cart");
                    if (cartItems != null) {
                        for (CartItem item : cartItems) {
                            cartCount += item.getQuantity();
                        }
                    }
                %>
                <li><a href="cart" class="btn-primary" style="padding: 0.5rem 1rem; text-decoration: none; border-radius: 8px;">Cart 🛒 (<%= cartCount %>)</a></li>
            </ul>
        </nav>
    </header>

    <main>
        <% 
            String activeCat = request.getParameter("categoryId");
            String activeSearch = request.getParameter("search");
            boolean hasCategory = activeCat != null && !activeCat.isEmpty();
            boolean hasSearch = activeSearch != null && !activeSearch.isEmpty();
            boolean isHomePage = !hasCategory && !hasSearch;

            if (isHomePage) { 
        %>
            <!-- Homepage Carousel -->
            <section class="hero-carousel">
                <div class="carousel-slide active" style="background-image: linear-gradient(rgba(0,0,0,0.3), rgba(0,0,0,0.3)), url('https://images.unsplash.com/photo-1483985988355-763728e1935b?w=1600&auto=format');">
                    <div class="carousel-content animate">
                        <h1>Define Your Style<br>With Premium Fashion</h1>
                        <p>Curated collections of designer wear, accessories, and luxury footwear.</p>
                    </div>
                </div>
                <div class="carousel-slide" style="background-image: linear-gradient(rgba(0,0,0,0.3), rgba(0,0,0,0.3)), url('https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?w=1600&auto=format&fit=crop&q=80');">
                    <div class="carousel-content">
                        <h1>Summer Collection<br>2026</h1>
                        <p>Lightweight, vibrant, and ready for the sun. Explore the latest drops.</p>
                    </div>
                </div>
                <div class="carousel-slide" style="background-image: linear-gradient(rgba(0,0,0,0.4), rgba(0,0,0,0.4)), url('https://images.unsplash.com/photo-1487222477894-8943e31ef7b2?w=1600&auto=format');">
                    <div class="carousel-content">
                        <h1>The Modern Gentleman</h1>
                        <p>Bespoke suits, sharp casuals, and premium essentials.</p>
                    </div>
                </div>
                
                <!-- Carousel Controls -->
                <div class="carousel-dots">
                    <span class="dot active" onclick="currentSlide(1)"></span>
                    <span class="dot" onclick="currentSlide(2)"></span>
                    <span class="dot" onclick="currentSlide(3)"></span>
                </div>
            </section>

            <script>
                let slideIndex = 0;
                let slides = document.getElementsByClassName("carousel-slide");
                let dots = document.getElementsByClassName("dot");
                let slideInterval;

                function showSlides() {
                    for (let i = 0; i < slides.length; i++) {
                        slides[i].classList.remove("active");
                        dots[i].classList.remove("active");
                    }
                    slideIndex++;
                    if (slideIndex > slides.length) {slideIndex = 1}
                    slides[slideIndex - 1].classList.add("active");
                    dots[slideIndex - 1].classList.add("active");
                }

                function currentSlide(n) {
                    clearInterval(slideInterval);
                    slideIndex = n - 1;
                    showSlides();
                    slideInterval = setInterval(showSlides, 2500);
                }

                if (slides.length > 0) {
                    slideInterval = setInterval(showSlides, 2500);
                }
            </script>
        <% 
            } else {
                String heroTitle = "Search Results";
                String heroSub = "Finding the best matches for your style.";
                String heroClass = "";

                if ("1".equals(activeCat)) {
                    heroTitle = "Women's Collection<br>Elegance Redefined";
                    heroSub = "Discover the latest trends in designer dresses, coats, and chic evening wear.";
                    heroClass = "hero-women";
                } else if ("2".equals(activeCat)) {
                    heroTitle = "Men's Collection<br>The Modern Gentleman";
                    heroSub = "Bespoke suits, sharp casuals, and premium essentials for every occasion.";
                    heroClass = "hero-men";
                } else if ("3".equals(activeCat)) {
                    heroTitle = "Exquisite Accessories<br>& Luxury Footwear";
                    heroSub = "Complete your look with our curated selection of timepieces, handbags, and Italian leather boots.";
                    heroClass = "hero-acc";
                } else if ("4".equals(activeCat)) {
                    heroTitle = "GenZ Trends<br>Main Character Energy";
                    heroSub = "Oversized fits, streetwear essentials, and viral fashion that defines a generation.";
                    heroClass = "hero-genz";
                }
        %>
            <section class="hero animate <%= heroClass %>">
                <h1><%= heroTitle %></h1>
                <p><%= heroSub %></p>
            </section>
        <% } %>

    <main class="shop-layout <%= hasCategory || hasSearch ? "" : "full-width" %>">
        <!-- Sidebar Filters (Only show in categories or search) -->
        <% if (hasCategory || hasSearch) { %>
        <aside class="shop-sidebar animate">
            <div class="sidebar-section">
                <h3>Filters</h3>
                <form action="home" method="get">
                    <input type="hidden" name="categoryId" value="<%= request.getParameter("categoryId") != null ? request.getParameter("categoryId") : "" %>">
                    <input type="hidden" name="search" value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>">
                    
                    <div class="filter-group">
                        <label>Price Range</label>
                        <div class="price-input-group">
                            <input type="number" name="minPrice" placeholder="Min" value="<%= request.getParameter("minPrice") != null ? request.getParameter("minPrice") : "" %>">
                            <input type="number" name="maxPrice" placeholder="Max" value="<%= request.getParameter("maxPrice") != null ? request.getParameter("maxPrice") : "" %>">
                        </div>
                    </div>

                    <div class="filter-group">
                        <label>Sort By</label>
                        <select name="sortBy" onchange="this.form.submit()">
                            <option value="newest" <%= "newest".equals(request.getParameter("sortBy")) ? "selected" : "" %>>Newest First</option>
                            <option value="price_low" <%= "price_low".equals(request.getParameter("sortBy")) ? "selected" : "" %>>Price: Low to High</option>
                            <option value="price_high" <%= "price_high".equals(request.getParameter("sortBy")) ? "selected" : "" %>>Price: High to Low</option>
                        </select>
                    </div>

                    <button type="submit" class="btn-apply-filters">Apply Filters</button>
                    <a href="home?categoryId=<%= request.getParameter("categoryId") != null ? request.getParameter("categoryId") : "" %>" class="btn-reset-sidebar">Clear All</a>
                </form>
            </div>
        </aside>
        <% } %>

        <!-- Product Content -->
        <section class="shop-content">
            <% if (isHomePage) { %>
                <h2 class="section-title text-center animate" style="text-align: center; margin-bottom: 2rem;">Featured Products</h2>
            <% } %>

            <div class="product-grid">
                <% 
                    List<Product> products = (List<Product>) request.getAttribute("productList");
                    if (products != null && !products.isEmpty()) {
                        int displayCount = 0;
                        int maxDisplay = products.size(); // Show all products available in the list

                        for (Product product : products) {
                            if (displayCount >= maxDisplay) break;
                            displayCount++;

                            String imgPath = product.getImageUrl();
                            if (imgPath != null && !imgPath.startsWith("http")) {
                                imgPath = request.getContextPath() + "/" + imgPath;
                            }
                %>
                    <div class="product-card animate" onclick="location.href='product-details?id=<%= product.getId() %>'">
                        <div class="product-image-wrapper">
                            <img src="<%= imgPath %>" alt="<%= product.getName() %>">
                        </div>
                        <div class="product-details-mini">
                            <span class="category-label"><%= product.getCategoryName() %></span>
                            <h3><%= product.getName() %></h3>
                            <div class="price-row">
                                <span class="price">$<%= String.format("%.2f", product.getPrice()) %></span>
                                <span class="view-details">VIEW →</span>
                            </div>
                        </div>
                    </div>
                <% 
                        }
                    } else { 
                %>
                    <div class="no-products">
                        <p>No products found matching your filters.</p>
                    </div>
                <% } %>
            </div>
        </section>
    </main>
    </main>

    <footer>
        <p>&copy; 2026 VogueHub Fashion Store. All rights reserved.</p>
    </footer>

    <!-- Custom JS -->
    <script src="js/main.js"></script>
</body>
</html>
