<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.fashionstore.model.Category" %>
<%@ page import="com.fashionstore.model.Product" %>

<%
    List<Category> categories = (List<Category>) request.getAttribute("categories");
    List<Product> products = (List<Product>) request.getAttribute("products");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Home - FashionStore</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">

    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/home.css">
</head>
<body>

    <jsp:include page="/WEB-INF/views/partials/header.jsp" />

    <main class="dashboard-shell">

        <section class="dashboard-topbar">
            <div class="brand-chip">
                <span class="brand-mark">F</span>
                <span class="brand-name">FashionStore</span>
            </div>

            <form action="<%= request.getContextPath() %>/products" method="get" class="dashboard-search">
                <input type="text" name="search" placeholder="Search products...">
                <button type="submit">⌕</button>
            </form>

            <div class="topbar-actions">
                <a href="<%= request.getContextPath() %>/cart" class="icon-btn">🛒</a>
                <a href="<%= request.getContextPath() %>/profile" class="icon-btn">❤</a>
                <a href="<%= request.getContextPath() %>/profile" class="profile-pill">My Account</a>
            </div>
        </section>

        <section class="dashboard-grid">

            <div class="hero-card">
                <div class="hero-left">
                    <span class="hero-badge">New Season Collection</span>
                    <h1>Elevate Your Everyday Style.</h1>
                    <p>
                        Discover trending outfits, accessories, and fashion essentials
                        curated for modern lifestyles.
                    </p>

                    <div class="hero-meta">
                        <div class="hero-number">01</div>
                        <div class="hero-line"></div>
                        <div class="hero-text">
                            Premium fashion picks designed to keep your style fresh and effortless.
                        </div>
                    </div>

                    <a href="<%= request.getContextPath() %>/products" class="hero-btn">
                        View All Products
                        <span>↗</span>
                    </a>

                    <div class="social-row">
                        <span>Follow us on:</span>
                        <span>○</span>
                        <span>○</span>
                        <span>○</span>
                        <span>○</span>
                    </div>
                </div>

                <div class="hero-right">
                    <%
                        if (products != null && !products.isEmpty()) {
                            Product featured = products.get(0);
                    %>
                        <img src="<%= request.getContextPath() %>/<%= featured.getImageUrl() %>"
                             alt="<%= featured.getProductName() %>">
                    <%
                        } else {
                    %>
                        <div class="hero-placeholder">Featured Product</div>
                    <%
                        }
                    %>
                </div>
            </div>

            <div class="right-column">

                <div class="mini-card color-card">
                    <h3>Popular Categories</h3>
                    <div class="color-dots">
                        <span class="dot blue"></span>
                        <span class="dot orange"></span>
                        <span class="dot green"></span>
                        <span class="dot red"></span>
                        <span class="dot aqua"></span>
                    </div>
                </div>

                <div class="mini-card product-mini">
                    <div class="mini-text">
                        <h3>New Arrivals</h3>
                        <p>Fresh fashion picks for your wardrobe.</p>
                    </div>
                    <%
                        if (products != null && products.size() > 1) {
                            Product p = products.get(1);
                    %>
                        <img src="<%= request.getContextPath() %>/<%= p.getImageUrl() %>"
                             alt="<%= p.getProductName() %>">
                    <%
                        }
                    %>
                </div>

                <div class="tall-card">
                    <%
                        if (products != null && products.size() > 2) {
                            Product p = products.get(2);
                    %>
                        <img src="<%= request.getContextPath() %>/<%= p.getImageUrl() %>"
                             alt="<%= p.getProductName() %>">
                        <div class="tall-card-content">
                            <h3><%= p.getProductName() %></h3>
                            <p>Boost your look with premium fashion.</p>
                        </div>
                    <%
                        }
                    %>
                </div>

            </div>

        </section>

        <section class="bottom-grid">

            <div class="info-card small-card">
                <div class="info-head">
                    <h3>Categories</h3>
                    <span>❤</span>
                </div>
                <p><%= categories != null ? categories.size() : 0 %> fashion sections.</p>

                <div class="thumb-row">
                    <%
                        if (categories != null && !categories.isEmpty()) {
                            int limit = Math.min(categories.size(), 3);
                            for (int i = 0; i < limit; i++) {
                    %>
                        <div class="thumb-box"><%= categories.get(i).getCategoryName().substring(0,1) %></div>
                    <%
                            }
                        }
                    %>
                </div>
            </div>

            <div class="info-card stats-card">
                <div class="avatars">
                    <span></span>
                    <span></span>
                    <span></span>
                </div>
                <div class="download-circle">
                    <strong>5M+</strong>
                    <span>Visitors</span>
                </div>
                <div class="rating-row">★ 4.8 reviews</div>
            </div>

            <div class="info-card wide-card">
                <div class="wide-content">
                    <span class="mini-badge">Popular</span>
                    <h3>Trending Fashion This Week</h3>
                    <p>Discover hand-picked trending products loved by customers.</p>
                </div>

                <%
                    if (products != null && products.size() > 3) {
                        Product p = products.get(3);
                %>
                    <img src="<%= request.getContextPath() %>/<%= p.getImageUrl() %>"
                         alt="<%= p.getProductName() %>">
                <%
                    }
                %>
            </div>

        </section>

    </main>

    <jsp:include page="/WEB-INF/views/partials/footer.jsp" />

</body>
</html>