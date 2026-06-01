<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.fashionstore.model.CartItem" %>

<%
    List<CartItem> cartItems = (List<CartItem>) request.getAttribute("cartItems");
    Double totalAmount = (Double) request.getAttribute("totalAmount");
    String error = request.getParameter("error");

    if (totalAmount == null) {
        totalAmount = 0.0;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cart - FashionStore</title>

    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/cart.css">
</head>
<body>

<%@ include file="/WEB-INF/views/partials/header.jsp" %>

    <main class="container cart-wrapper">

        <h1 class="page-title">Your Cart</h1>

        <%
            if ("stock".equals(error)) {
        %>
                <p class="cart-error">
                    Some items in your cart are no longer available in the selected quantity. Please update your cart.
                </p>
        <%
            }
        %>

        <%
            if (cartItems != null && !cartItems.isEmpty()) {
        %>

            <div class="cart-layout">

                <section class="cart-items-box">

                    <%
                        for (CartItem item : cartItems) {
                    %>
                            <div class="cart-item-card">

                                <div class="cart-item-image">
                                    <img src="<%= request.getContextPath() %>/<%= item.getImageUrl() %>"
                                         alt="<%= item.getProductName() %>">
                                </div>

                                <div class="cart-item-details">
                                    <h3><%= item.getProductName() %></h3>

                                    <p>Size: <strong><%= item.getSizeLabel() %></strong></p>
                                    <p>Unit Price: ₹<%= item.getUnitPrice() %></p>
                                    <p class="cart-subtotal">Subtotal: ₹<%= item.getSubtotal() %></p>

                                    <div class="cart-actions">

                                        <form action="<%= request.getContextPath() %>/cart" method="post" class="quantity-form">
                                            <input type="hidden" name="action" value="update">
                                            <input type="hidden" name="cartItemId" value="<%= item.getCartItemId() %>">

                                            <label>Quantity</label>
                                            <input type="number" name="quantity" value="<%= item.getQuantity() %>" min="1">

                                            <button type="submit" class="btn-primary btn-cart-action">
                                                Update
                                            </button>
                                        </form>

                                        <form action="<%= request.getContextPath() %>/cart" method="post">
                                            <input type="hidden" name="action" value="remove">
                                            <input type="hidden" name="cartItemId" value="<%= item.getCartItemId() %>">

                                            <button type="submit" class="remove-btn">
                                                Remove
                                            </button>
                                        </form>

                                    </div>
                                </div>

                            </div>
                    <%
                        }
                    %>

                </section>

                <aside class="cart-summary">
                    <h3>Order Summary</h3>

                    <div class="summary-row">
                        <span>Total</span>
                        <strong>₹<%= totalAmount %></strong>
                    </div>

                    <a href="<%= request.getContextPath() %>/checkout" class="btn-primary full-width">
                        Proceed to Checkout
                    </a>

                    <a href="<%= request.getContextPath() %>/products" class="continue-link">
                        Continue Shopping
                    </a>
                </aside>

            </div>

        <%
            } else {
        %>

            <div class="empty-cart">
                <h3>Your cart is empty</h3>
                <p>Browse products and add something you like.</p>

                <a href="<%= request.getContextPath() %>/products" class="btn-primary">
                    Shop Products
                </a>
            </div>

        <%
            }
        %>

    </main>

<%@ include file="/WEB-INF/views/partials/footer.jsp" %>

</body>
</html>