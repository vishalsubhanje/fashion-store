<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.fashionstore.model.Category" %>
<%@ page import="com.fashionstore.model.Product" %>

<%
    List<Category> categories = (List<Category>) request.getAttribute("categories");
    List<Product> products = (List<Product>) request.getAttribute("products");

    Integer selectedCategoryId = (Integer) request.getAttribute("selectedCategoryId");
    String selectedSize = (String) request.getAttribute("selectedSize");
    String search = (String) request.getAttribute("search");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Products - FashionStore</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">

    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/products.css">
</head>
<body>

    <jsp:include page="/WEB-INF/views/partials/header.jsp" />

    <main class="products-shell">

        <section class="products-hero">

            <div class="products-hero-left">
                <span class="page-badge">Fashion Collection</span>
                <h1>Explore Products</h1>
                <p>
                    Browse stylish clothing, footwear, and accessories. Use filters to find products that match your style.
                </p>
            </div>

            <form action="<%= request.getContextPath() %>/products" method="get" class="products-search-box">
                <input type="text" name="search"
                       value="<%= search != null ? search : "" %>"
                       placeholder="Search products...">
                <button type="submit">⌕</button>
            </form>

        </section>

        <section class="products-main-layout">

            <aside class="filter-panel">

                <h3>Filters</h3>

                <form action="<%= request.getContextPath() %>/products" method="get">

                    <div class="filter-group">
                        <label>Category</label>

                        <select name="categoryId">
                            <option value="">All Categories</option>

                            <%
                                if (categories != null) {
                                    for (Category category : categories) {
                                        boolean selected = selectedCategoryId != null
                                                && selectedCategoryId == category.getCategoryId();
                            %>
                                        <option value="<%= category.getCategoryId() %>"
                                            <%= selected ? "selected" : "" %>>
                                            <%= category.getCategoryName() %>
                                        </option>
                            <%
                                    }
                                }
                            %>
                        </select>
                    </div>

                    <div class="filter-group">
                        <label>Minimum Price</label>
                        <input type="number" name="minPrice"
                               value="<%= request.getAttribute("minPrice") != null ? request.getAttribute("minPrice") : "" %>"
                               placeholder="Min price">
                    </div>

                    <div class="filter-group">
                        <label>Maximum Price</label>
                        <input type="number" name="maxPrice"
                               value="<%= request.getAttribute("maxPrice") != null ? request.getAttribute("maxPrice") : "" %>"
                               placeholder="Max price">
                    </div>

                    <div class="filter-group">
                        <label>Size</label>

                        <select name="size">
                            <option value="">All Sizes</option>
                            <option value="S" <%= "S".equals(selectedSize) ? "selected" : "" %>>S</option>
                            <option value="M" <%= "M".equals(selectedSize) ? "selected" : "" %>>M</option>
                            <option value="L" <%= "L".equals(selectedSize) ? "selected" : "" %>>L</option>
                            <option value="XL" <%= "XL".equals(selectedSize) ? "selected" : "" %>>XL</option>
                            <option value="Free Size" <%= "Free Size".equals(selectedSize) ? "selected" : "" %>>Free Size</option>
                            <option value="7" <%= "7".equals(selectedSize) ? "selected" : "" %>>7</option>
                            <option value="8" <%= "8".equals(selectedSize) ? "selected" : "" %>>8</option>
                            <option value="9" <%= "9".equals(selectedSize) ? "selected" : "" %>>9</option>
                            <option value="10" <%= "10".equals(selectedSize) ? "selected" : "" %>>10</option>
                        </select>
                    </div>

                    <button type="submit" class="apply-filter-btn">
                        Apply Filters
                    </button>

                    <a href="<%= request.getContextPath() %>/products" class="clear-filter-link">
                        Clear Filters
                    </a>

                </form>

            </aside>

            <section class="products-content">

                <div class="products-top-row">
                    <div>
                        <span class="page-badge">Available Items</span>
                        <h2>Latest Fashion Picks</h2>
                    </div>

                    <p>
                        <%= products != null ? products.size() : 0 %> products found
                    </p>
                </div>

                <div class="product-grid">

                    <%
                        if (products != null && !products.isEmpty()) {
                            for (Product product : products) {
                    %>

                                <div class="product-card">

                                    <div class="product-image-wrap">
                                        <img src="<%= request.getContextPath() %>/<%= product.getImageUrl() %>"
                                             alt="<%= product.getProductName() %>">

                                        <span class="discount-pill">
                                            <%= product.getDiscountPercent() %>% OFF
                                        </span>
                                    </div>

                                    <div class="product-card-body">
                                        <h3><%= product.getProductName() %></h3>

                                        <p class="product-desc">
                                            <%= product.getDescription() %>
                                        </p>

                                        <div class="price-row">
                                            <div>
                                                <strong>₹<%= product.getFinalPrice() %></strong>
                                                <span>MRP ₹<%= product.getPrice() %></span>
                                            </div>
                                        </div>

                                        <a href="<%= request.getContextPath() %>/product-details?productId=<%= product.getProductId() %>"
                                           class="view-product-btn">
                                            View Details
                                            <span>↗</span>
                                        </a>
                                    </div>

                                </div>

                    <%
                            }
                        } else {
                    %>

                            <div class="empty-box">
                                <h3>No products found</h3>
                                <p>Try changing your search or filter options.</p>
                                <a href="<%= request.getContextPath() %>/products" class="view-product-btn">
                                    Reset Filters
                                    <span>↗</span>
                                </a>
                            </div>

                    <%
                        }
                    %>

                </div>

            </section>

        </section>

    </main>

    <jsp:include page="/WEB-INF/views/partials/footer.jsp" />

</body>
</html>