<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.fashionstore.model.Order" %>

<%
    Order order = (Order) request.getAttribute("order");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Order Success - FashionStore</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&display=swap" rel="stylesheet">

    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/style.css">
    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/order-success.css">
</head>
<body>

    <%@ include file="partials/header.jsp" %>

    <main class="order-success-wrapper">

        <div class="success-card">

            <div class="success-icon">✓</div>

            <h1>Order Placed Successfully!</h1>

            <p class="success-message">
                Thank you for shopping with FashionStore. Your order has been placed successfully.
            </p>

            <div class="order-info-box">

                <div class="info-row">
                    <span>Order ID</span>
                    <strong>#<%= order.getOrderId() %></strong>
                </div>

                <div class="info-row">
                    <span>Total Amount</span>
                    <strong>₹<%= order.getTotalAmount() %></strong>
                </div>

                <div class="info-row">
                    <span>Payment Method</span>
                    <strong><%= order.getPaymentMethod() %></strong>
                </div>

                <div class="info-row">
                    <span>Order Status</span>
                    <strong><%= order.getOrderStatus() %></strong>
                </div>

                <div class="info-row">
                    <span>Delivery Address</span>
                    <strong><%= order.getDeliveryAddress() %></strong>
                </div>

            </div>

            <div class="success-actions">

                <a href="<%= request.getContextPath() %>/products" class="btn-primary">
                    Continue Shopping
                </a>

                <a href="<%= request.getContextPath() %>/my-orders" class="btn-outline">
                    View My Orders
                </a>

            </div>

        </div>

    </main>

    <%@ include file="partials/footer.jsp" %>

</body>
</html>