<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.fashionstore.model.Product" %>
<%@ page import="com.fashionstore.model.ProductSize" %>

<%
    Product product = (Product) request.getAttribute("product");
    List<ProductSize> sizes = (List<ProductSize>) request.getAttribute("sizes");
    String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%= product.getProductName() %> - FashionStore</title>

    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/product-details.css">
</head>
<body>

    <jsp:include page="/WEB-INF/views/partials/header.jsp" />

    <main class="container product-details-wrapper">

        <div class="product-details-card">

            <div class="product-image-box">
                <img src="<%= request.getContextPath() %>/<%= product.getImageUrl() %>"
                     alt="<%= product.getProductName() %>">
            </div>

            <div class="product-info-box">
                <h1><%= product.getProductName() %></h1>

                <p class="product-description">
                    <%= product.getDescription() %>
                </p>

                <p class="product-main-price">
                    ₹<%= product.getFinalPrice() %>
                </p>

                <p class="product-discount">
                    MRP ₹<%= product.getPrice() %> |
                    <strong><%= product.getDiscountPercent() %>% off</strong>
                </p>

                <%
                    if ("stocklimit".equals(error)) {
                %>
                        <p class="stock-error">
                            Selected quantity exceeds available stock.
                        </p>
                <%
                    } else if ("outofstock".equals(error)) {
                %>
                        <p class="stock-error">
                            This size is currently out of stock.
                        </p>
                <%
                    }
                %>

                <form action="<%= request.getContextPath() %>/cart" method="post">

                    <input type="hidden" name="productId" value="<%= product.getProductId() %>">

                    <div class="form-group">
                        <label>Select Size</label>

                        <select name="sizeLabel" required>
                            <option value="">Choose size</option>

                            <%
                                if (sizes != null && !sizes.isEmpty()) {
                                    for (ProductSize size : sizes) {
                            %>
                                        <option value="<%= size.getSizeLabel() %>">
                                            <%= size.getSizeLabel() %>
                                            - Stock: <%= size.getStockQuantity() %>
                                        </option>
                            <%
                                    }
                                }
                            %>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>Quantity</label>
                        <input type="number" name="quantity" value="1" min="1" required>
                    </div>

                    <button type="submit" class="btn-primary">
                        Add to Cart
                    </button>

                    <a href="<%= request.getContextPath() %>/products" class="btn-outline back-btn">
                        Back to Products
                    </a>

                </form>
            </div>

        </div>

    </main>

    <jsp:include page="/WEB-INF/views/partials/footer.jsp" />

</body>
</html>